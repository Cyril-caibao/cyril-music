.class public final Lcom/multitrack/app/player/data/PlaylistItemEntity;
.super Ljava/lang/Object;
.source "Entities.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\n\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/multitrack/app/player/data/PlaylistItemEntity;",
        "",
        "id",
        "",
        "playlistId",
        "songId",
        "order",
        "",
        "(JJJI)V",
        "getId",
        "()J",
        "getOrder",
        "()I",
        "getPlaylistId",
        "getSongId",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final id:J

.field private final order:I

.field private final playlistId:J

.field private final songId:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JJJI)V
    .locals 0
    .param p1, "id"    # J
    .param p3, "playlistId"    # J
    .param p5, "songId"    # J
    .param p7, "order"    # I

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-wide p1, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->id:J

    .line 52
    iput-wide p3, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->playlistId:J

    .line 53
    iput-wide p5, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->songId:J

    .line 54
    iput p7, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->order:I

    .line 50
    return-void
.end method

.method public synthetic constructor <init>(JJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 10

    .line 50
    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_0

    .line 51
    const-wide/16 v0, 0x0

    move-wide v3, v0

    goto :goto_0

    .line 50
    :cond_0
    move-wide v3, p1

    :goto_0
    move-object v2, p0

    move-wide v5, p3

    move-wide v7, p5

    move/from16 v9, p7

    invoke-direct/range {v2 .. v9}, Lcom/multitrack/app/player/data/PlaylistItemEntity;-><init>(JJJI)V

    .line 55
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/player/data/PlaylistItemEntity;JJJIILjava/lang/Object;)Lcom/multitrack/app/player/data/PlaylistItemEntity;
    .locals 8

    move-object v0, p0

    and-int/lit8 v1, p8, 0x1

    if-eqz v1, :cond_0

    iget-wide v1, v0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->id:J

    goto :goto_0

    :cond_0
    move-wide v1, p1

    :goto_0
    and-int/lit8 v3, p8, 0x2

    if-eqz v3, :cond_1

    iget-wide v3, v0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->playlistId:J

    goto :goto_1

    :cond_1
    move-wide v3, p3

    :goto_1
    and-int/lit8 v5, p8, 0x4

    if-eqz v5, :cond_2

    iget-wide v5, v0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->songId:J

    goto :goto_2

    :cond_2
    move-wide v5, p5

    :goto_2
    and-int/lit8 v7, p8, 0x8

    if-eqz v7, :cond_3

    iget v7, v0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->order:I

    goto :goto_3

    :cond_3
    move v7, p7

    :goto_3
    move-wide p1, v1

    move-wide p3, v3

    move-wide p5, v5

    move p7, v7

    invoke-virtual/range {p0 .. p7}, Lcom/multitrack/app/player/data/PlaylistItemEntity;->copy(JJJI)Lcom/multitrack/app/player/data/PlaylistItemEntity;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->id:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->playlistId:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->songId:J

    return-wide v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->order:I

    return v0
.end method

.method public final copy(JJJI)Lcom/multitrack/app/player/data/PlaylistItemEntity;
    .locals 9

    new-instance v8, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    move-object v0, v8

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/multitrack/app/player/data/PlaylistItemEntity;-><init>(JJJI)V

    return-object v8
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/player/data/PlaylistItemEntity;

    iget-wide v3, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->id:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/PlaylistItemEntity;->id:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->playlistId:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/PlaylistItemEntity;->playlistId:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->songId:J

    iget-wide v5, v1, Lcom/multitrack/app/player/data/PlaylistItemEntity;->songId:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->order:I

    iget v1, v1, Lcom/multitrack/app/player/data/PlaylistItemEntity;->order:I

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getId()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->id:J

    return-wide v0
.end method

.method public final getOrder()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->order:I

    return v0
.end method

.method public final getPlaylistId()J
    .locals 2

    .line 52
    iget-wide v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->playlistId:J

    return-wide v0
.end method

.method public final getSongId()J
    .locals 2

    .line 53
    iget-wide v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->songId:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->playlistId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->songId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->order:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-wide v0, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->id:J

    iget-wide v2, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->playlistId:J

    iget-wide v4, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->songId:J

    iget v6, p0, Lcom/multitrack/app/player/data/PlaylistItemEntity;->order:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "PlaylistItemEntity(id="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playlistId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", songId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", order="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
