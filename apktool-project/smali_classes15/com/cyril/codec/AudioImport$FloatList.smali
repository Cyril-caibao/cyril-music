.class final Lcom/cyril/codec/AudioImport$FloatList;
.super Ljava/lang/Object;
.source "AudioImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/AudioImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FloatList"
.end annotation


# instance fields
.field private a:[F

.field private n:I


# direct methods
.method constructor <init>(I)V
    .locals 1

    .line 388
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [F

    iput-object p1, p0, Lcom/cyril/codec/AudioImport$FloatList;->a:[F

    return-void
.end method


# virtual methods
.method add(F)V
    .locals 4

    .line 391
    iget v0, p0, Lcom/cyril/codec/AudioImport$FloatList;->n:I

    iget-object v1, p0, Lcom/cyril/codec/AudioImport$FloatList;->a:[F

    array-length v1, v1

    if-ne v0, v1, :cond_0

    .line 392
    iget-object v0, p0, Lcom/cyril/codec/AudioImport$FloatList;->a:[F

    array-length v0, v0

    iget-object v1, p0, Lcom/cyril/codec/AudioImport$FloatList;->a:[F

    array-length v1, v1

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [F

    .line 393
    iget-object v1, p0, Lcom/cyril/codec/AudioImport$FloatList;->a:[F

    iget v2, p0, Lcom/cyril/codec/AudioImport$FloatList;->n:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 394
    iput-object v0, p0, Lcom/cyril/codec/AudioImport$FloatList;->a:[F

    .line 396
    :cond_0
    iget-object v0, p0, Lcom/cyril/codec/AudioImport$FloatList;->a:[F

    iget v1, p0, Lcom/cyril/codec/AudioImport$FloatList;->n:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cyril/codec/AudioImport$FloatList;->n:I

    aput p1, v0, v1

    .line 397
    return-void
.end method

.method toArray()[F
    .locals 4

    .line 400
    iget v0, p0, Lcom/cyril/codec/AudioImport$FloatList;->n:I

    new-array v0, v0, [F

    .line 401
    iget-object v1, p0, Lcom/cyril/codec/AudioImport$FloatList;->a:[F

    const/4 v2, 0x0

    iget v3, p0, Lcom/cyril/codec/AudioImport$FloatList;->n:I

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 402
    return-object v0
.end method
