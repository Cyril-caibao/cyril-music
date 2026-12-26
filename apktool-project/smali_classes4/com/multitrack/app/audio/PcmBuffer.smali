.class public final Lcom/multitrack/app/audio/PcmBuffer;
.super Ljava/lang/Object;
.source "PcmBuffer.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u001b\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001BM\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u001c\u0008\u0002\u0010\t\u001a\u0016\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\n\u00a2\u0006\u0002\u0010\u000bJ\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010 \u001a\u00020\u0006H\u00c6\u0003J\t\u0010!\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010#\u001a\u0016\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\nH\u00c6\u0003JY\u0010$\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u001c\u0008\u0002\u0010\t\u001a\u0016\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\nH\u00c6\u0001J\u0013\u0010%\u001a\u00020&2\u0008\u0010\'\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010(\u001a\u00020\u0003H\u00d6\u0001J\t\u0010)\u001a\u00020*H\u00d6\u0001R\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0008\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\r\"\u0004\u0008\u0011\u0010\u000fR\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R.\u0010\t\u001a\u0016\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019R\u001a\u0010\u0007\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u0013\"\u0004\u0008\u001b\u0010\u0015R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\r\"\u0004\u0008\u001d\u0010\u000f\u00a8\u0006+"
    }
    d2 = {
        "Lcom/multitrack/app/audio/PcmBuffer;",
        "",
        "sampleRate",
        "",
        "channels",
        "left",
        "",
        "right",
        "frames",
        "peaks",
        "Lkotlin/Triple;",
        "(II[F[FILkotlin/Triple;)V",
        "getChannels",
        "()I",
        "setChannels",
        "(I)V",
        "getFrames",
        "setFrames",
        "getLeft",
        "()[F",
        "setLeft",
        "([F)V",
        "getPeaks",
        "()Lkotlin/Triple;",
        "setPeaks",
        "(Lkotlin/Triple;)V",
        "getRight",
        "setRight",
        "getSampleRate",
        "setSampleRate",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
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
.field private channels:I

.field private frames:I

.field private left:[F

.field private peaks:Lkotlin/Triple;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Triple<",
            "[F[F[F>;"
        }
    .end annotation
.end field

.field private right:[F

.field private sampleRate:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/PcmBuffer;->$stable:I

    return-void
.end method

.method public constructor <init>(II[F[FILkotlin/Triple;)V
    .locals 1
    .param p1, "sampleRate"    # I
    .param p2, "channels"    # I
    .param p3, "left"    # [F
    .param p4, "right"    # [F
    .param p5, "frames"    # I
    .param p6, "peaks"    # Lkotlin/Triple;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II[F[FI",
            "Lkotlin/Triple<",
            "[F[F[F>;)V"
        }
    .end annotation

    const-string v0, "left"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    .line 9
    iput p2, p0, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    .line 10
    iput-object p3, p0, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    .line 11
    iput-object p4, p0, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    .line 12
    iput p5, p0, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    .line 14
    iput-object p6, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    .line 7
    return-void
.end method

.method public synthetic constructor <init>(II[F[FILkotlin/Triple;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    .line 7
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    .line 9
    const/4 p2, 0x2

    move v2, p2

    goto :goto_0

    .line 7
    :cond_0
    move v2, p2

    :goto_0
    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_1

    .line 14
    const/4 p6, 0x0

    move-object v6, p6

    goto :goto_1

    .line 7
    :cond_1
    move-object v6, p6

    :goto_1
    move-object v0, p0

    move v1, p1

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;)V

    .line 15
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/audio/PcmBuffer;II[F[FILkotlin/Triple;ILjava/lang/Object;)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move-object p5, v0

    move-object p6, v1

    move p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/multitrack/app/audio/PcmBuffer;->copy(II[F[FILkotlin/Triple;)Lcom/multitrack/app/audio/PcmBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    return v0
.end method

.method public final component3()[F
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    return-object v0
.end method

.method public final component4()[F
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    return-object v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    return v0
.end method

.method public final component6()Lkotlin/Triple;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Triple<",
            "[F[F[F>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    return-object v0
.end method

.method public final copy(II[F[FILkotlin/Triple;)Lcom/multitrack/app/audio/PcmBuffer;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II[F[FI",
            "Lkotlin/Triple<",
            "[F[F[F>;)",
            "Lcom/multitrack/app/audio/PcmBuffer;"
        }
    .end annotation

    const-string v0, "left"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/audio/PcmBuffer;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/multitrack/app/audio/PcmBuffer;-><init>(II[F[FILkotlin/Triple;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/audio/PcmBuffer;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/audio/PcmBuffer;

    iget v3, p0, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    iget v4, v1, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    iget v4, v1, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    iget-object v4, v1, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    iget-object v4, v1, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    iget v4, v1, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    iget-object v1, v1, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getChannels()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    return v0
.end method

.method public final getFrames()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    return v0
.end method

.method public final getLeft()[F
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    return-object v0
.end method

.method public final getPeaks()Lkotlin/Triple;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Triple<",
            "[F[F[F>;"
        }
    .end annotation

    .line 14
    iget-object v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    return-object v0
.end method

.method public final getRight()[F
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    return-object v0
.end method

.method public final getSampleRate()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    invoke-virtual {v2}, Lkotlin/Triple;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    return v1
.end method

.method public final setChannels(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 9
    iput p1, p0, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    return-void
.end method

.method public final setFrames(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 12
    iput p1, p0, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    return-void
.end method

.method public final setLeft([F)V
    .locals 1
    .param p1, "<set-?>"    # [F

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    iput-object p1, p0, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    return-void
.end method

.method public final setPeaks(Lkotlin/Triple;)V
    .locals 0
    .param p1, "<set-?>"    # Lkotlin/Triple;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/Triple<",
            "[F[F[F>;)V"
        }
    .end annotation

    .line 14
    iput-object p1, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    return-void
.end method

.method public final setRight([F)V
    .locals 1
    .param p1, "<set-?>"    # [F

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    iput-object p1, p0, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    return-void
.end method

.method public final setSampleRate(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 8
    iput p1, p0, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/multitrack/app/audio/PcmBuffer;->sampleRate:I

    iget v1, p0, Lcom/multitrack/app/audio/PcmBuffer;->channels:I

    iget-object v2, p0, Lcom/multitrack/app/audio/PcmBuffer;->left:[F

    invoke-static {v2}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/multitrack/app/audio/PcmBuffer;->right:[F

    invoke-static {v3}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/multitrack/app/audio/PcmBuffer;->frames:I

    iget-object v5, p0, Lcom/multitrack/app/audio/PcmBuffer;->peaks:Lkotlin/Triple;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PcmBuffer(sampleRate="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", channels="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", left="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", right="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", frames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", peaks="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
