.class final Lcom/cyril/app/DawExport$Seg;
.super Ljava/lang/Object;
.source "DawExport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/app/DawExport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Seg"
.end annotation


# instance fields
.field gain:F

.field l:[F

.field len:I

.field r:[F

.field start:J


# direct methods
.method constructor <init>()V
    .locals 1

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 279
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/cyril/app/DawExport$Seg;->gain:F

    return-void
.end method
