.class final Lcom/cyril/codec/Codec$BitReader;
.super Ljava/lang/Object;
.source "Codec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/Codec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BitReader"
.end annotation


# instance fields
.field bit:I

.field final buf:[B

.field pos:I


# direct methods
.method constructor <init>([B)V
    .locals 0

    .line 409
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cyril/codec/Codec$BitReader;->buf:[B

    return-void
.end method


# virtual methods
.method read(I)I
    .locals 6

    .line 412
    nop

    .line 413
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    if-ge v1, p1, :cond_3

    .line 414
    iget v3, p0, Lcom/cyril/codec/Codec$BitReader;->pos:I

    iget-object v4, p0, Lcom/cyril/codec/Codec$BitReader;->buf:[B

    array-length v4, v4

    if-lt v3, v4, :cond_0

    return v2

    .line 415
    :cond_0
    iget-object v3, p0, Lcom/cyril/codec/Codec$BitReader;->buf:[B

    iget v4, p0, Lcom/cyril/codec/Codec$BitReader;->pos:I

    aget-byte v3, v3, v4

    iget v4, p0, Lcom/cyril/codec/Codec$BitReader;->bit:I

    const/4 v5, 0x1

    shl-int v4, v5, v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    shl-int v3, v5, v1

    or-int/2addr v2, v3

    .line 416
    :cond_1
    iget v3, p0, Lcom/cyril/codec/Codec$BitReader;->bit:I

    add-int/2addr v3, v5

    iput v3, p0, Lcom/cyril/codec/Codec$BitReader;->bit:I

    const/16 v4, 0x8

    if-ne v3, v4, :cond_2

    iput v0, p0, Lcom/cyril/codec/Codec$BitReader;->bit:I

    iget v3, p0, Lcom/cyril/codec/Codec$BitReader;->pos:I

    add-int/2addr v3, v5

    iput v3, p0, Lcom/cyril/codec/Codec$BitReader;->pos:I

    .line 413
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 418
    :cond_3
    return v2
.end method
