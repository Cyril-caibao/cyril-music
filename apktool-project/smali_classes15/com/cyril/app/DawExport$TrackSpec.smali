.class final Lcom/cyril/app/DawExport$TrackSpec;
.super Ljava/lang/Object;
.source "DawExport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/app/DawExport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TrackSpec"
.end annotation


# instance fields
.field base:J

.field frames:J

.field name:Ljava/lang/String;

.field final segs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cyril/app/DawExport$Seg;",
            ">;"
        }
    .end annotation
.end field

.field start:J


# direct methods
.method constructor <init>()V
    .locals 1

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 287
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cyril/app/DawExport$TrackSpec;->segs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method sampleL(I)F
    .locals 9

    .line 290
    iget-wide v0, p0, Lcom/cyril/app/DawExport$TrackSpec;->base:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    .line 291
    iget-object p1, p0, Lcom/cyril/app/DawExport$TrackSpec;->segs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cyril/app/DawExport$Seg;

    .line 292
    iget-wide v3, v2, Lcom/cyril/app/DawExport$Seg;->start:J

    iget-wide v5, v2, Lcom/cyril/app/DawExport$Seg;->start:J

    iget v7, v2, Lcom/cyril/app/DawExport$Seg;->len:I

    int-to-long v7, v7

    add-long/2addr v5, v7

    .line 293
    cmp-long v7, v0, v3

    if-ltz v7, :cond_0

    cmp-long v5, v0, v5

    if-gez v5, :cond_0

    iget-object p1, v2, Lcom/cyril/app/DawExport$Seg;->l:[F

    sub-long/2addr v0, v3

    long-to-int v0, v0

    aget p1, p1, v0

    iget v0, v2, Lcom/cyril/app/DawExport$Seg;->gain:F

    mul-float/2addr p1, v0

    return p1

    .line 294
    :cond_0
    goto :goto_0

    .line 295
    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method sampleR(I)F
    .locals 9

    .line 299
    iget-wide v0, p0, Lcom/cyril/app/DawExport$TrackSpec;->base:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    .line 300
    iget-object p1, p0, Lcom/cyril/app/DawExport$TrackSpec;->segs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cyril/app/DawExport$Seg;

    .line 301
    iget-wide v3, v2, Lcom/cyril/app/DawExport$Seg;->start:J

    iget-wide v5, v2, Lcom/cyril/app/DawExport$Seg;->start:J

    iget v7, v2, Lcom/cyril/app/DawExport$Seg;->len:I

    int-to-long v7, v7

    add-long/2addr v5, v7

    .line 302
    cmp-long v7, v0, v3

    if-ltz v7, :cond_0

    cmp-long v5, v0, v5

    if-gez v5, :cond_0

    iget-object p1, v2, Lcom/cyril/app/DawExport$Seg;->r:[F

    sub-long/2addr v0, v3

    long-to-int v0, v0

    aget p1, p1, v0

    iget v0, v2, Lcom/cyril/app/DawExport$Seg;->gain:F

    mul-float/2addr p1, v0

    return p1

    .line 303
    :cond_0
    goto :goto_0

    .line 304
    :cond_1
    const/4 p1, 0x0

    return p1
.end method
