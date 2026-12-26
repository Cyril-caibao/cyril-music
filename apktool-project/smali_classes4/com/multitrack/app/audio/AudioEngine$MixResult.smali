.class public final Lcom/multitrack/app/audio/AudioEngine$MixResult;
.super Ljava/lang/Object;
.source "AudioEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/AudioEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MixResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0006H\u00c6\u0003J\'\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0006H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000b\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/multitrack/app/audio/AudioEngine$MixResult;",
        "",
        "left",
        "",
        "right",
        "frames",
        "",
        "([F[FI)V",
        "getFrames",
        "()I",
        "getLeft",
        "()[F",
        "getRight",
        "component1",
        "component2",
        "component3",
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
.field private final frames:I

.field private final left:[F

.field private final right:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->$stable:I

    return-void
.end method

.method public constructor <init>([F[FI)V
    .locals 1
    .param p1, "left"    # [F
    .param p2, "right"    # [F
    .param p3, "frames"    # I

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 567
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->left:[F

    iput-object p2, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->right:[F

    iput p3, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->frames:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/audio/AudioEngine$MixResult;[F[FIILjava/lang/Object;)Lcom/multitrack/app/audio/AudioEngine$MixResult;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->left:[F

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->right:[F

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->frames:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/multitrack/app/audio/AudioEngine$MixResult;->copy([F[FI)Lcom/multitrack/app/audio/AudioEngine$MixResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()[F
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->left:[F

    return-object v0
.end method

.method public final component2()[F
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->right:[F

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->frames:I

    return v0
.end method

.method public final copy([F[FI)Lcom/multitrack/app/audio/AudioEngine$MixResult;
    .locals 1

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/audio/AudioEngine$MixResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/multitrack/app/audio/AudioEngine$MixResult;-><init>([F[FI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/audio/AudioEngine$MixResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/audio/AudioEngine$MixResult;

    iget-object v3, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->left:[F

    iget-object v4, v1, Lcom/multitrack/app/audio/AudioEngine$MixResult;->left:[F

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->right:[F

    iget-object v4, v1, Lcom/multitrack/app/audio/AudioEngine$MixResult;->right:[F

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->frames:I

    iget v1, v1, Lcom/multitrack/app/audio/AudioEngine$MixResult;->frames:I

    if-eq v3, v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFrames()I
    .locals 1

    .line 567
    iget v0, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->frames:I

    return v0
.end method

.method public final getLeft()[F
    .locals 1

    .line 567
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->left:[F

    return-object v0
.end method

.method public final getRight()[F
    .locals 1

    .line 567
    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->right:[F

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->left:[F

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->right:[F

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->frames:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->left:[F

    invoke-static {v0}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->right:[F

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/multitrack/app/audio/AudioEngine$MixResult;->frames:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MixResult(left="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", right="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", frames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
