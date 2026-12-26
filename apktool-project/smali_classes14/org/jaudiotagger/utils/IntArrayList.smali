.class public Lorg/jaudiotagger/utils/IntArrayList;
.super Ljava/lang/Object;
.source "IntArrayList.java"


# static fields
.field private static final DEFAULT_GROW_AMOUNT:I = 0x100


# instance fields
.field private _size:I

.field private _start:I

.field private chunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private growAmount:I

.field private storage:[I


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .param p1, "growAmount"    # I

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    .line 33
    iput p1, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    .line 34
    new-array v0, p1, [I

    iput-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    .line 35
    return-void
.end method

.method public static createIntArrayList()Lorg/jaudiotagger/utils/IntArrayList;
    .locals 2

    .line 28
    new-instance v0, Lorg/jaudiotagger/utils/IntArrayList;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lorg/jaudiotagger/utils/IntArrayList;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public add(I)V
    .locals 3
    .param p1, "val"    # I

    .line 52
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    iget-object v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    array-length v1, v1

    if-lt v0, v1, :cond_0

    .line 53
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    iget-object v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    .line 55
    const/4 v0, 0x0

    iput v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 57
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    aput p1, v0, v1

    .line 58
    return-void
.end method

.method public addAll([I)V
    .locals 6
    .param p1, "other"    # [I

    .line 140
    const/4 v0, 0x0

    .line 141
    .local v0, "otherOff":I
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_3

    .line 142
    array-length v1, p1

    sub-int/2addr v1, v0

    iget v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    iget v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 143
    .local v1, "copyAmount":I
    const/16 v2, 0x20

    if-ge v1, v2, :cond_1

    .line 144
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v1, :cond_0

    .line 145
    iget-object v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    iget v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    add-int/lit8 v5, v0, 0x1

    .end local v0    # "otherOff":I
    .local v5, "otherOff":I
    aget v0, p1, v0

    aput v0, v3, v4

    .line 144
    add-int/lit8 v2, v2, 0x1

    move v0, v5

    goto :goto_1

    .end local v2    # "i":I
    .end local v5    # "otherOff":I
    .restart local v0    # "otherOff":I
    :cond_0
    goto :goto_2

    .line 147
    :cond_1
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    iget v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    invoke-static {p1, v0, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 148
    iget v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 149
    add-int/2addr v0, v1

    .line 151
    :goto_2
    array-length v2, p1

    if-ge v0, v2, :cond_2

    .line 152
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    iget-object v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    iget v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    new-array v2, v2, [I

    iput-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    .line 154
    const/4 v2, 0x0

    iput v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 156
    .end local v1    # "copyAmount":I
    :cond_2
    goto :goto_0

    .line 157
    :cond_3
    return-void
.end method

.method public clear()V
    .locals 1

    .line 160
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 161
    const/4 v0, 0x0

    iput v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 162
    iput v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    .line 163
    return-void
.end method

.method public contains(I)Z
    .locals 6
    .param p1, "needle"    # I

    .line 166
    const/4 v0, 0x0

    .local v0, "c":I
    :goto_0
    iget-object v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ge v0, v1, :cond_3

    .line 167
    iget-object v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 168
    .local v1, "chunk":[I
    if-nez v0, :cond_0

    iget v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    .line 169
    .local v2, "coff":I
    :cond_0
    move v4, v2

    .local v4, "i":I
    :goto_1
    iget v5, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    if-ge v4, v5, :cond_2

    .line 170
    aget v5, v1, v4

    if-ne v5, p1, :cond_1

    .line 171
    return v3

    .line 169
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 166
    .end local v1    # "chunk":[I
    .end local v2    # "coff":I
    .end local v4    # "i":I
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 174
    .end local v0    # "c":I
    :cond_3
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_4

    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    goto :goto_2

    :cond_4
    move v0, v2

    .line 175
    .local v0, "coff":I
    :goto_2
    move v1, v0

    .local v1, "i":I
    :goto_3
    iget v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    if-ge v1, v4, :cond_6

    .line 176
    iget-object v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    aget v4, v4, v1

    if-ne v4, p1, :cond_5

    .line 177
    return v3

    .line 175
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 178
    .end local v1    # "i":I
    :cond_6
    return v2
.end method

.method public fill(III)V
    .locals 6
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "val"    # I

    .line 108
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    add-int/2addr p1, v0

    .line 109
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    add-int/2addr p2, v0

    .line 110
    :goto_0
    if-ge p1, p2, :cond_3

    .line 111
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    div-int v0, p1, v0

    .line 112
    .local v0, "chunk":I
    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    rem-int v1, p1, v1

    .line 113
    .local v1, "off":I
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 114
    sub-int v2, p2, p1

    iget v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    sub-int/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 115
    .local v2, "toFill":I
    iget-object v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    add-int v4, v1, v2

    invoke-static {v3, v1, v4, p3}, Ljava/util/Arrays;->fill([IIII)V

    .line 116
    add-int/2addr p1, v2

    .line 117
    .end local v2    # "toFill":I
    goto :goto_1

    :cond_0
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_2

    .line 118
    sub-int v2, p2, p1

    iget v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    sub-int/2addr v4, v1

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 119
    .restart local v2    # "toFill":I
    iget-object v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    add-int v5, v1, v2

    invoke-static {v4, v1, v5, p3}, Ljava/util/Arrays;->fill([IIII)V

    .line 120
    iget v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    add-int v5, v1, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 121
    add-int/2addr p1, v2

    .line 122
    iget v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    iget v5, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    if-ne v4, v5, :cond_1

    .line 123
    iget-object v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    iget-object v5, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    iput v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 125
    iget v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    new-array v3, v3, [I

    iput-object v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    .line 127
    .end local v2    # "toFill":I
    :cond_1
    goto :goto_1

    .line 128
    :cond_2
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    iget-object v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    iput v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 130
    iget v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    new-array v2, v2, [I

    iput-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    .line 132
    .end local v0    # "chunk":I
    .end local v1    # "off":I
    :goto_1
    goto :goto_0

    .line 133
    :cond_3
    return-void
.end method

.method public get(I)I
    .locals 3
    .param p1, "index"    # I

    .line 88
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    add-int/2addr p1, v0

    .line 89
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    div-int v0, p1, v0

    .line 90
    .local v0, "chunk":I
    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    rem-int v1, p1, v1

    .line 91
    .local v1, "off":I
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    aget v2, v2, v1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    aget v2, v2, v1

    :goto_0
    return v2
.end method

.method public pop()V
    .locals 2

    .line 65
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    if-nez v0, :cond_1

    .line 66
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 67
    return-void

    .line 68
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    iget-object v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    .line 69
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    iput v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 71
    :cond_1
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    if-ne v0, v1, :cond_2

    .line 72
    return-void

    .line 73
    :cond_2
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    .line 74
    return-void
.end method

.method public push(I)V
    .locals 0
    .param p1, "id"    # I

    .line 61
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/IntArrayList;->add(I)V

    .line 62
    return-void
.end method

.method public set(II)V
    .locals 3
    .param p1, "index"    # I
    .param p2, "value"    # I

    .line 77
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    add-int/2addr p1, v0

    .line 78
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    div-int v0, p1, v0

    .line 79
    .local v0, "chunk":I
    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    rem-int v1, p1, v1

    .line 81
    .local v1, "off":I
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 82
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    aput p2, v2, v1

    goto :goto_0

    .line 84
    :cond_0
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    aput p2, v2, v1

    .line 85
    :goto_0
    return-void
.end method

.method public shift()I
    .locals 4

    .line 95
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 98
    :cond_1
    :goto_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/utils/IntArrayList;->get(I)I

    move-result v1

    .line 99
    .local v1, "ret":I
    iget v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    .line 100
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_2

    iget v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    iget v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    if-lt v2, v3, :cond_2

    .line 101
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 102
    iput v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    .line 104
    :cond_2
    return v1
.end method

.method public size()I
    .locals 2

    .line 136
    iget-object v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    mul-int/2addr v0, v1

    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    add-int/2addr v0, v1

    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public toArray()[I
    .locals 6

    .line 38
    iget v0, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    iget-object v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    iget v1, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    sub-int/2addr v0, v1

    new-array v0, v0, [I

    .line 39
    .local v0, "result":[I
    const/4 v1, 0x0

    .line 40
    .local v1, "off":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-ge v2, v3, :cond_1

    .line 41
    iget-object v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 42
    .local v3, "chunk":[I
    if-nez v2, :cond_0

    iget v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    .line 43
    .local v4, "aoff":I
    :cond_0
    iget v5, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    sub-int/2addr v5, v4

    invoke-static {v3, v4, v0, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    iget v5, p0, Lorg/jaudiotagger/utils/IntArrayList;->growAmount:I

    add-int/2addr v1, v5

    .line 40
    .end local v3    # "chunk":[I
    .end local v4    # "aoff":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 46
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lorg/jaudiotagger/utils/IntArrayList;->chunks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_2

    iget v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->_start:I

    :cond_2
    move v2, v4

    .line 47
    .local v2, "aoff":I
    iget-object v3, p0, Lorg/jaudiotagger/utils/IntArrayList;->storage:[I

    iget v4, p0, Lorg/jaudiotagger/utils/IntArrayList;->_size:I

    sub-int/2addr v4, v2

    invoke-static {v3, v2, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    return-object v0
.end method
