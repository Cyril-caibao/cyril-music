.class public final Lcom/cyril/codec/Gated$Encoded;
.super Ljava/lang/Object;
.source "Gated.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/Gated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Encoded"
.end annotation


# instance fields
.field public data:[B

.field public kept:I

.field public total:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ratio()D
    .locals 4

    .line 45
    iget v0, p0, Lcom/cyril/codec/Gated$Encoded;->total:I

    if-gtz v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/cyril/codec/Gated$Encoded;->kept:I

    int-to-double v0, v0

    iget v2, p0, Lcom/cyril/codec/Gated$Encoded;->total:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    :goto_0
    return-wide v0
.end method
