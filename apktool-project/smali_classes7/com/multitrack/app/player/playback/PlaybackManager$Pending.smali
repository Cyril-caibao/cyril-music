.class final Lcom/multitrack/app/player/playback/PlaybackManager$Pending;
.super Ljava/lang/Object;
.source "PlaybackManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/playback/PlaybackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pending"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0018\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B;\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\u0006\u0012\u0006\u0010\u000c\u001a\u00020\n\u00a2\u0006\u0002\u0010\rJ\u000f\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\nH\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\nH\u00c6\u0003JK\u0010\u001e\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u000c\u001a\u00020\nH\u00c6\u0001J\u0013\u0010\u001f\u001a\u00020\n2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010!\u001a\u00020\u0006H\u00d6\u0001J\t\u0010\"\u001a\u00020#H\u00d6\u0001R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u000b\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0011R\u0011\u0010\u000c\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u000f\u00a8\u0006$"
    }
    d2 = {
        "Lcom/multitrack/app/player/playback/PlaybackManager$Pending;",
        "",
        "list",
        "",
        "Lcom/multitrack/app/player/data/SongEntity;",
        "index",
        "",
        "pos",
        "",
        "autoPlay",
        "",
        "repeat",
        "shuffle",
        "(Ljava/util/List;IJZIZ)V",
        "getAutoPlay",
        "()Z",
        "getIndex",
        "()I",
        "getList",
        "()Ljava/util/List;",
        "getPos",
        "()J",
        "getRepeat",
        "getShuffle",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
        "",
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


# instance fields
.field private final autoPlay:Z

.field private final index:I

.field private final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final pos:J

.field private final repeat:I

.field private final shuffle:Z


# direct methods
.method public constructor <init>(Ljava/util/List;IJZIZ)V
    .locals 1
    .param p1, "list"    # Ljava/util/List;
    .param p2, "index"    # I
    .param p3, "pos"    # J
    .param p5, "autoPlay"    # Z
    .param p6, "repeat"    # I
    .param p7, "shuffle"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;IJZIZ)V"
        }
    .end annotation

    const-string v0, "list"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->list:Ljava/util/List;

    .line 76
    iput p2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->index:I

    .line 77
    iput-wide p3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->pos:J

    .line 78
    iput-boolean p5, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->autoPlay:Z

    .line 79
    iput p6, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->repeat:I

    .line 80
    iput-boolean p7, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->shuffle:Z

    .line 74
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/playback/PlaybackManager$Pending;Ljava/util/List;IJZIZILjava/lang/Object;)Lcom/multitrack/app/player/playback/PlaybackManager$Pending;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->list:Ljava/util/List;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget p2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->index:I

    :cond_1
    move p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->pos:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget-boolean p5, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->autoPlay:Z

    :cond_3
    move v2, p5

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget p6, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->repeat:I

    :cond_4
    move v3, p6

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget-boolean p7, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->shuffle:Z

    :cond_5
    move v4, p7

    move-object p2, p0

    move-object p3, p1

    move p4, p9

    move-wide p5, v0

    move p7, v2

    move p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->copy(Ljava/util/List;IJZIZ)Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->list:Ljava/util/List;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->index:I

    return v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->pos:J

    return-wide v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->autoPlay:Z

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->repeat:I

    return v0
.end method

.method public final component6()Z
    .locals 1

    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->shuffle:Z

    return v0
.end method

.method public final copy(Ljava/util/List;IJZIZ)Lcom/multitrack/app/player/playback/PlaybackManager$Pending;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;IJZIZ)",
            "Lcom/multitrack/app/player/playback/PlaybackManager$Pending;"
        }
    .end annotation

    const-string v0, "list"

    move-object v9, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;-><init>(Ljava/util/List;IJZIZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;

    iget-object v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->list:Ljava/util/List;

    iget-object v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->list:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->index:I

    iget v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->index:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->pos:J

    iget-wide v5, v1, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->pos:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-boolean v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->autoPlay:Z

    iget-boolean v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->autoPlay:Z

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->repeat:I

    iget v4, v1, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->repeat:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget-boolean v3, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->shuffle:Z

    iget-boolean v1, v1, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->shuffle:Z

    if-eq v3, v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAutoPlay()Z
    .locals 1

    .line 78
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->autoPlay:Z

    return v0
.end method

.method public final getIndex()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->index:I

    return v0
.end method

.method public final getList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/data/SongEntity;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->list:Ljava/util/List;

    return-object v0
.end method

.method public final getPos()J
    .locals 2

    .line 77
    iget-wide v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->pos:J

    return-wide v0
.end method

.method public final getRepeat()I
    .locals 1

    .line 79
    iget v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->repeat:I

    return v0
.end method

.method public final getShuffle()Z
    .locals 1

    .line 80
    iget-boolean v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->shuffle:Z

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->list:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->index:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->pos:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->autoPlay:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->repeat:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->shuffle:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->list:Ljava/util/List;

    iget v1, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->index:I

    iget-wide v2, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->pos:J

    iget-boolean v4, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->autoPlay:Z

    iget v5, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->repeat:I

    iget-boolean v6, p0, Lcom/multitrack/app/player/playback/PlaybackManager$Pending;->shuffle:Z

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Pending(list="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", index="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", autoPlay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", repeat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", shuffle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
