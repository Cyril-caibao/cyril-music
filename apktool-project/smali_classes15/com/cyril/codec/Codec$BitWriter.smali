.class final Lcom/cyril/codec/Codec$BitWriter;
.super Ljava/lang/Object;
.source "Codec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/Codec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BitWriter"
.end annotation


# instance fields
.field bit:I

.field buf:[B

.field pos:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 381
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/cyril/codec/Codec$BitWriter;->buf:[B

    return-void
.end method


# virtual methods
.method toByteArray()[B
    .locals 4

    .line 399
    iget v0, p0, Lcom/cyril/codec/Codec$BitWriter;->bit:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cyril/codec/Codec$BitWriter;->pos:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/cyril/codec/Codec$BitWriter;->pos:I

    add-int/lit8 v0, v0, 0x1

    :goto_0
    new-array v1, v0, [B

    .line 400
    iget-object v2, p0, Lcom/cyril/codec/Codec$BitWriter;->buf:[B

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 401
    return-object v1
.end method

.method write(II)V
    .locals 7

    .line 384
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_2

    .line 385
    const/4 v2, 0x1

    shl-int v3, v2, v1

    and-int/2addr v3, p1

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/cyril/codec/Codec$BitWriter;->buf:[B

    iget v4, p0, Lcom/cyril/codec/Codec$BitWriter;->pos:I

    aget-byte v5, v3, v4

    iget v6, p0, Lcom/cyril/codec/Codec$BitWriter;->bit:I

    shl-int v6, v2, v6

    int-to-byte v6, v6

    or-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 386
    :cond_0
    iget v3, p0, Lcom/cyril/codec/Codec$BitWriter;->bit:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/cyril/codec/Codec$BitWriter;->bit:I

    const/16 v4, 0x8

    if-ne v3, v4, :cond_1

    .line 387
    iput v0, p0, Lcom/cyril/codec/Codec$BitWriter;->bit:I

    .line 388
    iget v3, p0, Lcom/cyril/codec/Codec$BitWriter;->pos:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/cyril/codec/Codec$BitWriter;->pos:I

    .line 389
    iget v2, p0, Lcom/cyril/codec/Codec$BitWriter;->pos:I

    iget-object v3, p0, Lcom/cyril/codec/Codec$BitWriter;->buf:[B

    array-length v3, v3

    if-lt v2, v3, :cond_1

    .line 390
    iget-object v2, p0, Lcom/cyril/codec/Codec$BitWriter;->buf:[B

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [B

    .line 391
    iget-object v3, p0, Lcom/cyril/codec/Codec$BitWriter;->buf:[B

    iget-object v4, p0, Lcom/cyril/codec/Codec$BitWriter;->buf:[B

    array-length v4, v4

    invoke-static {v3, v0, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 392
    iput-object v2, p0, Lcom/cyril/codec/Codec$BitWriter;->buf:[B

    .line 384
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 396
    :cond_2
    return-void
.end method
