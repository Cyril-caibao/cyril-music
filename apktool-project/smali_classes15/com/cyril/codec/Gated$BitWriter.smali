.class final Lcom/cyril/codec/Gated$BitWriter;
.super Ljava/lang/Object;
.source "Gated.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyril/codec/Gated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BitWriter"
.end annotation


# instance fields
.field private acc:I

.field private nbits:I

.field private final out:Ljava/io/ByteArrayOutputStream;


# direct methods
.method constructor <init>(Ljava/io/ByteArrayOutputStream;)V
    .locals 0

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 194
    iput-object p1, p0, Lcom/cyril/codec/Gated$BitWriter;->out:Ljava/io/ByteArrayOutputStream;

    .line 195
    return-void
.end method


# virtual methods
.method bit(I)V
    .locals 1

    .line 198
    iget v0, p0, Lcom/cyril/codec/Gated$BitWriter;->acc:I

    shl-int/lit8 v0, v0, 0x1

    and-int/lit8 p1, p1, 0x1

    or-int/2addr p1, v0

    iput p1, p0, Lcom/cyril/codec/Gated$BitWriter;->acc:I

    .line 199
    iget p1, p0, Lcom/cyril/codec/Gated$BitWriter;->nbits:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/cyril/codec/Gated$BitWriter;->nbits:I

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 200
    iget-object p1, p0, Lcom/cyril/codec/Gated$BitWriter;->out:Ljava/io/ByteArrayOutputStream;

    iget v0, p0, Lcom/cyril/codec/Gated$BitWriter;->acc:I

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 201
    const/4 p1, 0x0

    iput p1, p0, Lcom/cyril/codec/Gated$BitWriter;->acc:I

    .line 202
    iput p1, p0, Lcom/cyril/codec/Gated$BitWriter;->nbits:I

    .line 204
    :cond_0
    return-void
.end method

.method bits(II)V
    .locals 1

    .line 207
    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ltz p2, :cond_0

    ushr-int v0, p1, p2

    and-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cyril/codec/Gated$BitWriter;->bit(I)V

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 208
    :cond_0
    return-void
.end method

.method flush()V
    .locals 1

    .line 216
    nop

    :goto_0
    iget v0, p0, Lcom/cyril/codec/Gated$BitWriter;->nbits:I

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/cyril/codec/Gated$BitWriter;->bit(I)V

    goto :goto_0

    .line 217
    :cond_0
    return-void
.end method

.method writeByte(I)V
    .locals 1

    .line 211
    iget v0, p0, Lcom/cyril/codec/Gated$BitWriter;->nbits:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cyril/codec/Gated$BitWriter;->out:Ljava/io/ByteArrayOutputStream;

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 212
    :cond_0
    and-int/lit16 p1, p1, 0xff

    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Lcom/cyril/codec/Gated$BitWriter;->bits(II)V

    .line 213
    :goto_0
    return-void
.end method
