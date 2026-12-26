.class final Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;
.super Ljava/lang/Object;
.source "CompressedDecoder.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/CompressedDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrackInfo"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J1\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000b\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;",
        "",
        "mime",
        "",
        "sampleRate",
        "",
        "durationUs",
        "",
        "channels",
        "(Ljava/lang/String;IJI)V",
        "getChannels",
        "()I",
        "getDurationUs",
        "()J",
        "getMime",
        "()Ljava/lang/String;",
        "getSampleRate",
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
.field private final channels:I

.field private final durationUs:J

.field private final mime:Ljava/lang/String;

.field private final sampleRate:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IJI)V
    .locals 1
    .param p1, "mime"    # Ljava/lang/String;
    .param p2, "sampleRate"    # I
    .param p3, "durationUs"    # J
    .param p5, "channels"    # I

    const-string v0, "mime"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->mime:Ljava/lang/String;

    iput p2, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->sampleRate:I

    iput-wide p3, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->durationUs:J

    iput p5, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->channels:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;Ljava/lang/String;IJIILjava/lang/Object;)Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->mime:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->sampleRate:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->durationUs:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p5, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->channels:I

    :cond_3
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move p4, p7

    move-wide p5, v0

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->copy(Ljava/lang/String;IJI)Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->mime:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->sampleRate:I

    return v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->durationUs:J

    return-wide v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->channels:I

    return v0
.end method

.method public final copy(Ljava/lang/String;IJI)Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;
    .locals 7

    const-string v0, "mime"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;-><init>(Ljava/lang/String;IJI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;

    iget-object v3, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->mime:Ljava/lang/String;

    iget-object v4, v1, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->mime:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->sampleRate:I

    iget v4, v1, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->sampleRate:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->durationUs:J

    iget-wide v5, v1, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->durationUs:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->channels:I

    iget v1, v1, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->channels:I

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getChannels()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->channels:I

    return v0
.end method

.method public final getDurationUs()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->durationUs:J

    return-wide v0
.end method

.method public final getMime()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->mime:Ljava/lang/String;

    return-object v0
.end method

.method public final getSampleRate()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->sampleRate:I

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->mime:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->sampleRate:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->durationUs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->channels:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->mime:Ljava/lang/String;

    iget v1, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->sampleRate:I

    iget-wide v2, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->durationUs:J

    iget v4, p0, Lcom/multitrack/app/audio/CompressedDecoder$TrackInfo;->channels:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "TrackInfo(mime="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", sampleRate="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", durationUs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", channels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
