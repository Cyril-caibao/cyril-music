.class public final Lcom/cyril/codec/NeuralContainer$Parsed;
.super Ljava/lang/Object;
.source "NeuralContainer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/NeuralContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Parsed"
.end annotation


# instance fields
.field public codes:[I

.field public codesR:[I

.field public header:Lcom/cyril/codec/NeuralContainer$Header;

.field public media:[B

.field public resGain:F

.field public residual:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/cyril/codec/NeuralContainer$Parsed;->resGain:F

    return-void
.end method
