.class public final Lcom/multitrack/app/audio/AiDenoise$Result;
.super Ljava/lang/Object;
.source "AiDenoise.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/AiDenoise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0016\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/multitrack/app/audio/AiDenoise$Result;",
        "",
        "model",
        "Lcom/multitrack/app/audio/AiDenoise$Model;",
        "averageDropDb",
        "",
        "frames",
        "",
        "(Lcom/multitrack/app/audio/AiDenoise$Model;FI)V",
        "getAverageDropDb",
        "()F",
        "getFrames",
        "()I",
        "getModel",
        "()Lcom/multitrack/app/audio/AiDenoise$Model;",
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
.field private final averageDropDb:F

.field private final frames:I

.field private final model:Lcom/multitrack/app/audio/AiDenoise$Model;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/multitrack/app/audio/AiDenoise$Model;FI)V
    .locals 1
    .param p1, "model"    # Lcom/multitrack/app/audio/AiDenoise$Model;
    .param p2, "averageDropDb"    # F
    .param p3, "frames"    # I

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->model:Lcom/multitrack/app/audio/AiDenoise$Model;

    .line 66
    iput p2, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->averageDropDb:F

    .line 67
    iput p3, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->frames:I

    .line 63
    return-void
.end method

.method public static synthetic copy$default(Lcom/multitrack/app/audio/AiDenoise$Result;Lcom/multitrack/app/audio/AiDenoise$Model;FIILjava/lang/Object;)Lcom/multitrack/app/audio/AiDenoise$Result;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->model:Lcom/multitrack/app/audio/AiDenoise$Model;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->averageDropDb:F

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->frames:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/multitrack/app/audio/AiDenoise$Result;->copy(Lcom/multitrack/app/audio/AiDenoise$Model;FI)Lcom/multitrack/app/audio/AiDenoise$Result;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/multitrack/app/audio/AiDenoise$Model;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->model:Lcom/multitrack/app/audio/AiDenoise$Model;

    return-object v0
.end method

.method public final component2()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->averageDropDb:F

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->frames:I

    return v0
.end method

.method public final copy(Lcom/multitrack/app/audio/AiDenoise$Model;FI)Lcom/multitrack/app/audio/AiDenoise$Result;
    .locals 1

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/multitrack/app/audio/AiDenoise$Result;

    invoke-direct {v0, p1, p2, p3}, Lcom/multitrack/app/audio/AiDenoise$Result;-><init>(Lcom/multitrack/app/audio/AiDenoise$Model;FI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/multitrack/app/audio/AiDenoise$Result;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/multitrack/app/audio/AiDenoise$Result;

    iget-object v3, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->model:Lcom/multitrack/app/audio/AiDenoise$Model;

    iget-object v4, v1, Lcom/multitrack/app/audio/AiDenoise$Result;->model:Lcom/multitrack/app/audio/AiDenoise$Model;

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->averageDropDb:F

    iget v4, v1, Lcom/multitrack/app/audio/AiDenoise$Result;->averageDropDb:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->frames:I

    iget v1, v1, Lcom/multitrack/app/audio/AiDenoise$Result;->frames:I

    if-eq v3, v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getAverageDropDb()F
    .locals 1

    .line 66
    iget v0, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->averageDropDb:F

    return v0
.end method

.method public final getFrames()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->frames:I

    return v0
.end method

.method public final getModel()Lcom/multitrack/app/audio/AiDenoise$Model;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->model:Lcom/multitrack/app/audio/AiDenoise$Model;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->model:Lcom/multitrack/app/audio/AiDenoise$Model;

    invoke-virtual {v0}, Lcom/multitrack/app/audio/AiDenoise$Model;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->averageDropDb:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->frames:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->model:Lcom/multitrack/app/audio/AiDenoise$Model;

    iget v1, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->averageDropDb:F

    iget v2, p0, Lcom/multitrack/app/audio/AiDenoise$Result;->frames:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Result(model="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", averageDropDb="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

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
