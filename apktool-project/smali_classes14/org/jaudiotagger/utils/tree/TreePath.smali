.class public Lorg/jaudiotagger/utils/tree/TreePath;
.super Ljava/lang/Object;
.source "TreePath.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private transient lastPathComponent:Ljava/lang/Object;

.field private parentPath:Lorg/jaudiotagger/utils/tree/TreePath;


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1, "singlePath"    # Ljava/lang/Object;

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    if-eqz p1, :cond_0

    .line 84
    iput-object p1, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    .line 85
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    .line 86
    return-void

    .line 83
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "path in TreePath must be non null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected constructor <init>(Lorg/jaudiotagger/utils/tree/TreePath;Ljava/lang/Object;)V
    .locals 2
    .param p1, "parent"    # Lorg/jaudiotagger/utils/tree/TreePath;
    .param p2, "lastElement"    # Ljava/lang/Object;

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    if-eqz p2, :cond_0

    .line 95
    iput-object p1, p0, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    .line 96
    iput-object p2, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    .line 97
    return-void

    .line 94
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "path in TreePath must be non null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .locals 3
    .param p1, "path"    # [Ljava/lang/Object;

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    if-eqz p1, :cond_1

    array-length v0, p1

    if-eqz v0, :cond_1

    .line 68
    array-length v0, p1

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    aget-object v0, p1, v0

    iput-object v0, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    .line 69
    array-length v0, p1

    if-le v0, v1, :cond_0

    .line 70
    new-instance v0, Lorg/jaudiotagger/utils/tree/TreePath;

    array-length v2, p1

    sub-int/2addr v2, v1

    invoke-direct {v0, p1, v2}, Lorg/jaudiotagger/utils/tree/TreePath;-><init>([Ljava/lang/Object;I)V

    iput-object v0, p0, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    .line 71
    :cond_0
    return-void

    .line 67
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "path in TreePath must be non null and not empty."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected constructor <init>([Ljava/lang/Object;I)V
    .locals 2
    .param p1, "path"    # [Ljava/lang/Object;
    .param p2, "length"    # I

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    add-int/lit8 v0, p2, -0x1

    aget-object v0, p1, v0

    iput-object v0, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    .line 105
    const/4 v0, 0x1

    if-le p2, v0, :cond_0

    .line 106
    new-instance v0, Lorg/jaudiotagger/utils/tree/TreePath;

    add-int/lit8 v1, p2, -0x1

    invoke-direct {v0, p1, v1}, Lorg/jaudiotagger/utils/tree/TreePath;-><init>([Ljava/lang/Object;I)V

    iput-object v0, p0, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    .line 107
    :cond_0
    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 5
    .param p1, "s"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 316
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 318
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    .line 319
    .local v0, "values":Ljava/util/Vector;
    const/4 v1, 0x0

    .line 320
    .local v1, "indexCounter":I
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v2

    .line 322
    .local v2, "maxCounter":I
    if-ge v1, v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 323
    const-string v4, "lastPathComponent"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 324
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    .line 325
    add-int/lit8 v1, v1, 0x1

    .line 327
    :cond_0
    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 3
    .param p1, "s"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 301
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 303
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 304
    .local v0, "values":Ljava/util/Vector;
    const/4 v1, 0x1

    .line 306
    .local v1, "writePath":Z
    iget-object v2, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    instance-of v2, v2, Ljava/io/Serializable;

    if-eqz v2, :cond_0

    .line 308
    const-string v2, "lastPathComponent"

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 309
    iget-object v2, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 311
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 312
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 195
    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    .line 196
    return v0

    .line 197
    :cond_0
    instance-of v1, p1, Lorg/jaudiotagger/utils/tree/TreePath;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 198
    move-object v1, p1

    check-cast v1, Lorg/jaudiotagger/utils/tree/TreePath;

    .line 200
    .local v1, "oTreePath":Lorg/jaudiotagger/utils/tree/TreePath;
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/TreePath;->getPathCount()I

    move-result v3

    invoke-virtual {v1}, Lorg/jaudiotagger/utils/tree/TreePath;->getPathCount()I

    move-result v4

    if-eq v3, v4, :cond_1

    .line 201
    return v2

    .line 202
    :cond_1
    move-object v3, p0

    .local v3, "path":Lorg/jaudiotagger/utils/tree/TreePath;
    :goto_0
    if-eqz v3, :cond_3

    .line 203
    iget-object v4, v3, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    iget-object v5, v1, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    .line 204
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 205
    return v2

    .line 207
    :cond_2
    iget-object v1, v1, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    .line 202
    iget-object v3, v3, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    goto :goto_0

    .line 209
    .end local v3    # "path":Lorg/jaudiotagger/utils/tree/TreePath;
    :cond_3
    return v0

    .line 211
    .end local v1    # "oTreePath":Lorg/jaudiotagger/utils/tree/TreePath;
    :cond_4
    return v2
.end method

.method public getLastPathComponent()Ljava/lang/Object;
    .locals 1

    .line 146
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    return-object v0
.end method

.method public getParentPath()Lorg/jaudiotagger/utils/tree/TreePath;
    .locals 1

    .line 277
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    return-object v0
.end method

.method public getPath()[Ljava/lang/Object;
    .locals 5

    .line 129
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/TreePath;->getPathCount()I

    move-result v0

    .line 130
    .local v0, "i":I
    add-int/lit8 v1, v0, -0x1

    .end local v0    # "i":I
    .local v1, "i":I
    new-array v0, v0, [Ljava/lang/Object;

    .line 132
    .local v0, "result":[Ljava/lang/Object;
    move-object v2, p0

    .local v2, "path":Lorg/jaudiotagger/utils/tree/TreePath;
    :goto_0
    if-eqz v2, :cond_0

    .line 133
    add-int/lit8 v3, v1, -0x1

    .end local v1    # "i":I
    .local v3, "i":I
    iget-object v4, v2, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    aput-object v4, v0, v1

    .line 132
    iget-object v2, v2, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    move v1, v3

    goto :goto_0

    .line 135
    .end local v2    # "path":Lorg/jaudiotagger/utils/tree/TreePath;
    .end local v3    # "i":I
    .restart local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public getPathComponent(I)Ljava/lang/Object;
    .locals 4
    .param p1, "element"    # I

    .line 173
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/TreePath;->getPathCount()I

    move-result v0

    .line 175
    .local v0, "pathLength":I
    if-ltz p1, :cond_1

    if-ge p1, v0, :cond_1

    .line 178
    move-object v1, p0

    .line 180
    .local v1, "path":Lorg/jaudiotagger/utils/tree/TreePath;
    add-int/lit8 v2, v0, -0x1

    .local v2, "i":I
    :goto_0
    if-eq v2, p1, :cond_0

    .line 181
    iget-object v1, v1, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    .line 180
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 183
    .end local v2    # "i":I
    :cond_0
    iget-object v2, v1, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    return-object v2

    .line 176
    .end local v1    # "path":Lorg/jaudiotagger/utils/tree/TreePath;
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Index "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is out of the specified range"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getPathCount()I
    .locals 2

    .line 155
    const/4 v0, 0x0

    .line 156
    .local v0, "result":I
    move-object v1, p0

    .local v1, "path":Lorg/jaudiotagger/utils/tree/TreePath;
    :goto_0
    if-eqz v1, :cond_0

    .line 157
    add-int/lit8 v0, v0, 0x1

    .line 156
    iget-object v1, v1, Lorg/jaudiotagger/utils/tree/TreePath;->parentPath:Lorg/jaudiotagger/utils/tree/TreePath;

    goto :goto_0

    .line 159
    .end local v1    # "path":Lorg/jaudiotagger/utils/tree/TreePath;
    :cond_0
    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 221
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/TreePath;->lastPathComponent:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public isDescendant(Lorg/jaudiotagger/utils/tree/TreePath;)Z
    .locals 3
    .param p1, "aTreePath"    # Lorg/jaudiotagger/utils/tree/TreePath;

    .line 241
    if-ne p1, p0, :cond_0

    .line 242
    const/4 v0, 0x1

    return v0

    .line 244
    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 245
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/TreePath;->getPathCount()I

    move-result v1

    .line 246
    .local v1, "pathLength":I
    invoke-virtual {p1}, Lorg/jaudiotagger/utils/tree/TreePath;->getPathCount()I

    move-result v2

    .line 248
    .local v2, "oPathLength":I
    if-ge v2, v1, :cond_1

    .line 250
    return v0

    .line 251
    :cond_1
    :goto_0
    add-int/lit8 v0, v2, -0x1

    .end local v2    # "oPathLength":I
    .local v0, "oPathLength":I
    if-le v2, v1, :cond_2

    .line 252
    invoke-virtual {p1}, Lorg/jaudiotagger/utils/tree/TreePath;->getParentPath()Lorg/jaudiotagger/utils/tree/TreePath;

    move-result-object p1

    move v2, v0

    goto :goto_0

    .line 253
    :cond_2
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/TreePath;->equals(Ljava/lang/Object;)Z

    move-result v2

    return v2

    .line 255
    .end local v0    # "oPathLength":I
    .end local v1    # "pathLength":I
    :cond_3
    return v0
.end method

.method public pathByAddingChild(Ljava/lang/Object;)Lorg/jaudiotagger/utils/tree/TreePath;
    .locals 2
    .param p1, "child"    # Ljava/lang/Object;

    .line 266
    if-eqz p1, :cond_0

    .line 269
    new-instance v0, Lorg/jaudiotagger/utils/tree/TreePath;

    invoke-direct {v0, p0, p1}, Lorg/jaudiotagger/utils/tree/TreePath;-><init>(Lorg/jaudiotagger/utils/tree/TreePath;Ljava/lang/Object;)V

    return-object v0

    .line 267
    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Null child not allowed"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 287
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 289
    .local v0, "tempSpot":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .local v1, "counter":I
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/TreePath;->getPathCount()I

    move-result v2

    .local v2, "maxCounter":I
    :goto_0
    if-ge v1, v2, :cond_1

    .line 291
    if-lez v1, :cond_0

    .line 292
    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 293
    :cond_0
    invoke-virtual {p0, v1}, Lorg/jaudiotagger/utils/tree/TreePath;->getPathComponent(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 290
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 295
    .end local v1    # "counter":I
    .end local v2    # "maxCounter":I
    :cond_1
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 296
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
