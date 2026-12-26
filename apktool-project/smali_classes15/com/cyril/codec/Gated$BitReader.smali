.class final Lcom/cyril/codec/Gated$BitReader;
.super Ljava/lang/Object;
.source "Gated.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/Gated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BitReader"
.end annotation


# instance fields
.field private acc:I

.field private final d:[B

.field private nbits:I

.field private pos:I


# direct methods
.method constructor <init>([BI)V
    .locals 0

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    iput-object p1, p0, Lcom/cyril/codec/Gated$BitReader;->d:[B

    .line 228
    iput p2, p0, Lcom/cyril/codec/Gated$BitReader;->pos:I

    .line 229
    return-void
.end method


# virtual methods
.method bitRead()I
    .locals 3

    .line 232
    iget v0, p0, Lcom/cyril/codec/Gated$BitReader;->nbits:I

    if-nez v0, :cond_1

    .line 233
    iget v0, p0, Lcom/cyril/codec/Gated$BitReader;->pos:I

    iget-object v1, p0, Lcom/cyril/codec/Gated$BitReader;->d:[B

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/cyril/codec/Gated$BitReader;->d:[B

    iget v1, p0, Lcom/cyril/codec/Gated$BitReader;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cyril/codec/Gated$BitReader;->pos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/cyril/codec/Gated$BitReader;->acc:I

    .line 235
    const/16 v0, 0x8

    iput v0, p0, Lcom/cyril/codec/Gated$BitReader;->nbits:I

    .line 237
    :cond_1
    iget v0, p0, Lcom/cyril/codec/Gated$BitReader;->acc:I

    ushr-int/lit8 v0, v0, 0x7

    and-int/lit8 v0, v0, 0x1

    .line 238
    iget v1, p0, Lcom/cyril/codec/Gated$BitReader;->acc:I

    shl-int/lit8 v1, v1, 0x1

    and-int/lit16 v1, v1, 0xff

    iput v1, p0, Lcom/cyril/codec/Gated$BitReader;->acc:I

    .line 239
    iget v1, p0, Lcom/cyril/codec/Gated$BitReader;->nbits:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/cyril/codec/Gated$BitReader;->nbits:I

    .line 240
    return v0
.end method

.method bitsRead(I)I
    .locals 3

    .line 244
    nop

    .line 245
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v0, p1, :cond_0

    shl-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Lcom/cyril/codec/Gated$BitReader;->bitRead()I

    move-result v2

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 246
    :cond_0
    return v1
.end method

.method byteRead()I
    .locals 3

    .line 250
    iget v0, p0, Lcom/cyril/codec/Gated$BitReader;->nbits:I

    if-nez v0, :cond_1

    .line 251
    iget v0, p0, Lcom/cyril/codec/Gated$BitReader;->pos:I

    iget-object v1, p0, Lcom/cyril/codec/Gated$BitReader;->d:[B

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, -0x1

    return v0

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/cyril/codec/Gated$BitReader;->d:[B

    iget v1, p0, Lcom/cyril/codec/Gated$BitReader;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cyril/codec/Gated$BitReader;->pos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0

    .line 254
    :cond_1
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/cyril/codec/Gated$BitReader;->bitsRead(I)I

    move-result v0

    return v0
.end method
