.class public Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
.super Ljava/lang/Object;
.source "DefaultMutableTreeNode.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Lorg/jaudiotagger/utils/tree/MutableTreeNode;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PathBetweenNodesEnumeration;,
        Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$BreadthFirstEnumeration;,
        Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PostorderEnumeration;,
        Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PreorderEnumeration;
    }
.end annotation


# static fields
.field public static final EMPTY_ENUMERATION:Ljava/util/Enumeration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Enumeration<",
            "Lorg/jaudiotagger/utils/tree/TreeNode;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected allowsChildren:Z

.field protected children:Ljava/util/Vector;

.field protected parent:Lorg/jaudiotagger/utils/tree/MutableTreeNode;

.field protected transient userObject:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 79
    new-instance v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$1;

    invoke-direct {v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$1;-><init>()V

    sput-object v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->EMPTY_ENUMERATION:Ljava/util/Enumeration;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 116
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;-><init>(Ljava/lang/Object;)V

    .line 117
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .param p1, "userObject"    # Ljava/lang/Object;

    .line 127
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;-><init>(Ljava/lang/Object;Z)V

    .line 128
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Z)V
    .locals 1
    .param p1, "userObject"    # Ljava/lang/Object;
    .param p2, "allowsChildren"    # Z

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->parent:Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 143
    iput-boolean p2, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->allowsChildren:Z

    .line 144
    iput-object p1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    .line 145
    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 3
    .param p1, "s"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 1283
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 1285
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 1287
    .local v0, "tValues":[Ljava/lang/Object;
    array-length v1, v0

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const-string v2, "userObject"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1288
    const/4 v1, 0x1

    aget-object v1, v0, v1

    iput-object v1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    .line 1289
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

    .line 1268
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 1270
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    instance-of v0, v0, Ljava/io/Serializable;

    if-eqz v0, :cond_0

    .line 1271
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 1272
    .local v0, "tValues":[Ljava/lang/Object;
    const-string v2, "userObject"

    aput-object v2, v0, v1

    .line 1273
    const/4 v1, 0x1

    iget-object v2, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    aput-object v2, v0, v1

    goto :goto_0

    .line 1275
    .end local v0    # "tValues":[Ljava/lang/Object;
    :cond_0
    new-array v0, v1, [Ljava/lang/Object;

    .line 1276
    .restart local v0    # "tValues":[Ljava/lang/Object;
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 1277
    return-void
.end method


# virtual methods
.method public add(Lorg/jaudiotagger/utils/tree/MutableTreeNode;)V
    .locals 1
    .param p1, "newChild"    # Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 402
    if-eqz p1, :cond_0

    invoke-interface {p1}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 403
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, p1, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->insert(Lorg/jaudiotagger/utils/tree/MutableTreeNode;I)V

    goto :goto_0

    .line 405
    :cond_0
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->insert(Lorg/jaudiotagger/utils/tree/MutableTreeNode;I)V

    .line 406
    :goto_0
    return-void
.end method

.method public breadthFirstEnumeration()Ljava/util/Enumeration;
    .locals 1

    .line 788
    new-instance v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$BreadthFirstEnumeration;

    invoke-direct {v0, p0, p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$BreadthFirstEnumeration;-><init>(Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;Lorg/jaudiotagger/utils/tree/TreeNode;)V

    return-object v0
.end method

.method public children()Ljava/util/Enumeration;
    .locals 1

    .line 287
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 288
    sget-object v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->EMPTY_ENUMERATION:Ljava/util/Enumeration;

    return-object v0

    .line 290
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public clone()Ljava/lang/Object;
    .locals 4

    .line 1246
    const/4 v0, 0x0

    .line 1249
    .local v0, "newNode":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-object v0, v1

    .line 1252
    const/4 v1, 0x0

    iput-object v1, v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    .line 1253
    iput-object v1, v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->parent:Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1258
    nop

    .line 1260
    return-object v0

    .line 1255
    :catch_0
    move-exception v1

    .line 1257
    .local v1, "e":Ljava/lang/CloneNotSupportedException;
    new-instance v2, Ljava/lang/Error;

    invoke-virtual {v1}, Ljava/lang/CloneNotSupportedException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public depthFirstEnumeration()Ljava/util/Enumeration;
    .locals 1

    .line 805
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->postorderEnumeration()Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public getAllowsChildren()Z
    .locals 1

    .line 318
    iget-boolean v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->allowsChildren:Z

    return v0
.end method

.method public getChildAfter(Lorg/jaudiotagger/utils/tree/TreeNode;)Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 3
    .param p1, "aChild"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 906
    if-eqz p1, :cond_2

    .line 910
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getIndex(Lorg/jaudiotagger/utils/tree/TreeNode;)I

    move-result v0

    .line 912
    .local v0, "index":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 916
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    .line 917
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    return-object v1

    .line 919
    :cond_0
    const/4 v1, 0x0

    return-object v1

    .line 913
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "node is not a child"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 907
    .end local v0    # "index":I
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "argument is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 2
    .param p1, "index"    # I

    .line 236
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    if-eqz v0, :cond_0

    .line 239
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/TreeNode;

    return-object v0

    .line 237
    :cond_0
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    const-string v1, "node has no children"

    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getChildBefore(Lorg/jaudiotagger/utils/tree/TreeNode;)Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 3
    .param p1, "aChild"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 937
    if-eqz p1, :cond_2

    .line 941
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getIndex(Lorg/jaudiotagger/utils/tree/TreeNode;)I

    move-result v0

    .line 943
    .local v0, "index":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 947
    if-lez v0, :cond_0

    .line 948
    add-int/lit8 v1, v0, -0x1

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    return-object v1

    .line 950
    :cond_0
    const/4 v1, 0x0

    return-object v1

    .line 944
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "argument is not a child"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 938
    .end local v0    # "index":I
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "argument is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getChildCount()I
    .locals 1

    .line 248
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 249
    const/4 v0, 0x0

    return v0

    .line 251
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getDepth()I
    .locals 4

    .line 550
    const/4 v0, 0x0

    .line 551
    .local v0, "last":Ljava/lang/Object;
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->breadthFirstEnumeration()Ljava/util/Enumeration;

    move-result-object v1

    .line 553
    .local v1, "enum_":Ljava/util/Enumeration;
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 554
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 557
    :cond_0
    if-eqz v0, :cond_1

    .line 561
    move-object v2, v0

    check-cast v2, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    invoke-virtual {v2}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getLevel()I

    move-result v2

    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getLevel()I

    move-result v3

    sub-int/2addr v2, v3

    return v2

    .line 558
    :cond_1
    new-instance v2, Ljava/lang/Error;

    const-string v3, "nodes should be null"

    invoke-direct {v2, v3}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getFirstChild()Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 2

    .line 869
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 872
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    return-object v0

    .line 870
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "node has no children"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getFirstLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    .locals 2

    .line 1091
    move-object v0, p0

    .line 1093
    .local v0, "node":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :goto_0
    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isLeaf()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1094
    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getFirstChild()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    goto :goto_0

    .line 1097
    :cond_0
    return-object v0
.end method

.method public getIndex(Lorg/jaudiotagger/utils/tree/TreeNode;)I
    .locals 2
    .param p1, "aChild"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 269
    if-eqz p1, :cond_1

    .line 273
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isNodeChild(Lorg/jaudiotagger/utils/tree/TreeNode;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 274
    const/4 v0, -0x1

    return v0

    .line 276
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v0

    return v0

    .line 270
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "argument is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLastChild()Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 2

    .line 884
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 887
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    return-object v0

    .line 885
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "node has no children"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLastLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    .locals 2

    .line 1111
    move-object v0, p0

    .line 1113
    .local v0, "node":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :goto_0
    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isLeaf()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1114
    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getLastChild()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    goto :goto_0

    .line 1117
    :cond_0
    return-object v0
.end method

.method public getLeafCount()I
    .locals 4

    .line 1200
    const/4 v0, 0x0

    .line 1203
    .local v0, "count":I
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->breadthFirstEnumeration()Ljava/util/Enumeration;

    move-result-object v1

    .line 1205
    .local v1, "enum_":Ljava/util/Enumeration;
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1206
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 1207
    .local v2, "node":Lorg/jaudiotagger/utils/tree/TreeNode;
    invoke-interface {v2}, Lorg/jaudiotagger/utils/tree/TreeNode;->isLeaf()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1208
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1212
    .end local v2    # "node":Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_1
    const/4 v2, 0x1

    if-lt v0, v2, :cond_2

    .line 1216
    return v0

    .line 1213
    :cond_2
    new-instance v2, Ljava/lang/Error;

    const-string v3, "tree has zero leaves"

    invoke-direct {v2, v3}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getLevel()I
    .locals 3

    .line 574
    const/4 v0, 0x0

    .line 576
    .local v0, "levels":I
    move-object v1, p0

    .line 577
    .local v1, "ancestor":Lorg/jaudiotagger/utils/tree/TreeNode;
    :goto_0
    invoke-interface {v1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v2

    move-object v1, v2

    if-eqz v2, :cond_0

    .line 578
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 581
    :cond_0
    return v0
.end method

.method public getNextLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    .locals 3

    .line 1142
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 1144
    .local v0, "myParent":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-nez v0, :cond_0

    .line 1145
    const/4 v1, 0x0

    return-object v1

    .line 1147
    :cond_0
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getNextSibling()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v1

    .line 1149
    .local v1, "nextSibling":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-eqz v1, :cond_1

    .line 1150
    invoke-virtual {v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getFirstLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v2

    return-object v2

    .line 1152
    :cond_1
    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getNextLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v2

    return-object v2
.end method

.method public getNextNode()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    .locals 3

    .line 685
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    if-nez v0, :cond_3

    .line 687
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getNextSibling()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v0

    .line 689
    .local v0, "nextSibling":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-nez v0, :cond_2

    .line 690
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 693
    .local v1, "aNode":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :goto_0
    if-nez v1, :cond_0

    .line 694
    const/4 v2, 0x0

    return-object v2

    .line 697
    :cond_0
    invoke-virtual {v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getNextSibling()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v0

    .line 698
    if-eqz v0, :cond_1

    .line 699
    return-object v0

    .line 702
    :cond_1
    invoke-virtual {v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 703
    goto :goto_0

    .line 705
    .end local v1    # "aNode":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :cond_2
    return-object v0

    .line 708
    .end local v0    # "nextSibling":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    return-object v0
.end method

.method public getNextSibling()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    .locals 4

    .line 1020
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 1022
    .local v0, "myParent":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-nez v0, :cond_0

    .line 1023
    const/4 v1, 0x0

    .local v1, "retval":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    goto :goto_0

    .line 1025
    .end local v1    # "retval":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :cond_0
    invoke-virtual {v0, p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildAfter(Lorg/jaudiotagger/utils/tree/TreeNode;)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 1028
    .restart local v1    # "retval":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isNodeSibling(Lorg/jaudiotagger/utils/tree/TreeNode;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 1029
    :cond_1
    new-instance v2, Ljava/lang/Error;

    const-string v3, "child of parent is not a sibling"

    invoke-direct {v2, v3}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1032
    :cond_2
    :goto_1
    return-object v1
.end method

.method public getParent()Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 1

    .line 224
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->parent:Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    return-object v0
.end method

.method public getPath()[Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 1

    .line 594
    const/4 v0, 0x0

    invoke-virtual {p0, p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;I)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    return-object v0
.end method

.method protected getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;I)[Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 2
    .param p1, "aNode"    # Lorg/jaudiotagger/utils/tree/TreeNode;
    .param p2, "depth"    # I

    .line 614
    if-nez p1, :cond_1

    .line 615
    if-nez p2, :cond_0

    .line 616
    const/4 v0, 0x0

    return-object v0

    .line 618
    :cond_0
    new-array v0, p2, [Lorg/jaudiotagger/utils/tree/TreeNode;

    .local v0, "retNodes":[Lorg/jaudiotagger/utils/tree/TreeNode;
    goto :goto_0

    .line 620
    .end local v0    # "retNodes":[Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_1
    add-int/lit8 p2, p2, 0x1

    .line 621
    invoke-interface {p1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;I)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    .line 622
    .restart local v0    # "retNodes":[Lorg/jaudiotagger/utils/tree/TreeNode;
    array-length v1, v0

    sub-int/2addr v1, p2

    aput-object p1, v0, v1

    .line 624
    :goto_0
    return-object v0
.end method

.method public getPreviousLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    .locals 3

    .line 1177
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 1179
    .local v0, "myParent":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-nez v0, :cond_0

    .line 1180
    const/4 v1, 0x0

    return-object v1

    .line 1182
    :cond_0
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getPreviousSibling()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v1

    .line 1184
    .local v1, "previousSibling":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-eqz v1, :cond_1

    .line 1185
    invoke-virtual {v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getLastLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v2

    return-object v2

    .line 1187
    :cond_1
    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getPreviousLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v2

    return-object v2
.end method

.method public getPreviousNode()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    .locals 3

    .line 726
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 728
    .local v0, "myParent":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-nez v0, :cond_0

    .line 729
    const/4 v1, 0x0

    return-object v1

    .line 732
    :cond_0
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getPreviousSibling()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v1

    .line 734
    .local v1, "previousSibling":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-eqz v1, :cond_2

    .line 735
    invoke-virtual {v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v2

    if-nez v2, :cond_1

    .line 736
    return-object v1

    .line 738
    :cond_1
    invoke-virtual {v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getLastLeaf()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    move-result-object v2

    return-object v2

    .line 740
    :cond_2
    return-object v0
.end method

.method public getPreviousSibling()Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    .locals 4

    .line 1047
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 1049
    .local v0, "myParent":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    if-nez v0, :cond_0

    .line 1050
    const/4 v1, 0x0

    .local v1, "retval":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    goto :goto_0

    .line 1052
    .end local v1    # "retval":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :cond_0
    invoke-virtual {v0, p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildBefore(Lorg/jaudiotagger/utils/tree/TreeNode;)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    check-cast v1, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 1055
    .restart local v1    # "retval":Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;
    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0, v1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isNodeSibling(Lorg/jaudiotagger/utils/tree/TreeNode;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 1056
    :cond_1
    new-instance v2, Ljava/lang/Error;

    const-string v3, "child of parent is not a sibling"

    invoke-direct {v2, v3}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1059
    :cond_2
    :goto_1
    return-object v1
.end method

.method public getRoot()Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 2

    .line 650
    move-object v0, p0

    .line 654
    .local v0, "ancestor":Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_0
    move-object v1, v0

    .line 655
    .local v1, "previous":Lorg/jaudiotagger/utils/tree/TreeNode;
    invoke-interface {v0}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    .line 656
    if-nez v0, :cond_0

    .line 658
    return-object v1
.end method

.method public getSharedAncestor(Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;)Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 7
    .param p1, "aNode"    # Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 475
    if-ne p1, p0, :cond_0

    .line 476
    return-object p0

    .line 477
    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 478
    return-object v0

    .line 484
    :cond_1
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getLevel()I

    move-result v1

    .line 485
    .local v1, "level1":I
    invoke-virtual {p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getLevel()I

    move-result v2

    .line 487
    .local v2, "level2":I
    if-le v2, v1, :cond_2

    .line 488
    sub-int v3, v2, v1

    .line 489
    .local v3, "diff":I
    move-object v4, p1

    .line 490
    .local v4, "node1":Lorg/jaudiotagger/utils/tree/TreeNode;
    move-object v5, p0

    .local v5, "node2":Lorg/jaudiotagger/utils/tree/TreeNode;
    goto :goto_0

    .line 492
    .end local v3    # "diff":I
    .end local v4    # "node1":Lorg/jaudiotagger/utils/tree/TreeNode;
    .end local v5    # "node2":Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_2
    sub-int v3, v1, v2

    .line 493
    .restart local v3    # "diff":I
    move-object v4, p0

    .line 494
    .restart local v4    # "node1":Lorg/jaudiotagger/utils/tree/TreeNode;
    move-object v5, p1

    .line 498
    .restart local v5    # "node2":Lorg/jaudiotagger/utils/tree/TreeNode;
    :goto_0
    if-lez v3, :cond_3

    .line 499
    invoke-interface {v4}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v4

    .line 500
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 509
    :cond_3
    if-ne v4, v5, :cond_4

    .line 510
    return-object v4

    .line 512
    :cond_4
    invoke-interface {v4}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v4

    .line 513
    invoke-interface {v5}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v5

    .line 514
    if-nez v4, :cond_3

    .line 517
    if-nez v4, :cond_5

    if-nez v5, :cond_5

    .line 521
    return-object v0

    .line 518
    :cond_5
    new-instance v0, Ljava/lang/Error;

    const-string v6, "nodes should be null"

    invoke-direct {v0, v6}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getSiblingCount()I
    .locals 2

    .line 997
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    .line 999
    .local v0, "myParent":Lorg/jaudiotagger/utils/tree/TreeNode;
    if-nez v0, :cond_0

    .line 1000
    const/4 v1, 0x1

    return v1

    .line 1002
    :cond_0
    invoke-interface {v0}, Lorg/jaudiotagger/utils/tree/TreeNode;->getChildCount()I

    move-result v1

    return v1
.end method

.method public getUserObject()Ljava/lang/Object;
    .locals 1

    .line 341
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    return-object v0
.end method

.method public getUserObjectPath()[Ljava/lang/Object;
    .locals 4

    .line 633
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getPath()[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    .line 634
    .local v0, "realPath":[Lorg/jaudiotagger/utils/tree/TreeNode;
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/Object;

    .line 636
    .local v1, "retPath":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "counter":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    .line 637
    aget-object v3, v0, v2

    check-cast v3, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 638
    invoke-virtual {v3}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getUserObject()Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    .line 636
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 639
    .end local v2    # "counter":I
    :cond_0
    return-object v1
.end method

.method public insert(Lorg/jaudiotagger/utils/tree/MutableTreeNode;I)V
    .locals 2
    .param p1, "newChild"    # Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    .param p2, "childIndex"    # I

    .line 170
    iget-boolean v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->allowsChildren:Z

    if-eqz v0, :cond_4

    .line 172
    if-eqz p1, :cond_3

    .line 174
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isNodeAncestor(Lorg/jaudiotagger/utils/tree/TreeNode;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 178
    invoke-interface {p1}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 180
    .local v0, "oldParent":Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    if-eqz v0, :cond_0

    .line 181
    invoke-interface {v0, p1}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->remove(Lorg/jaudiotagger/utils/tree/MutableTreeNode;)V

    .line 183
    :cond_0
    invoke-interface {p1, p0}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->setParent(Lorg/jaudiotagger/utils/tree/MutableTreeNode;)V

    .line 184
    iget-object v1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    if-nez v1, :cond_1

    .line 185
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    .line 187
    :cond_1
    iget-object v1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    invoke-virtual {v1, p1, p2}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 188
    return-void

    .line 175
    .end local v0    # "oldParent":Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "new child is an ancestor"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 173
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "new child is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 171
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "node does not allow children"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isLeaf()Z
    .locals 1

    .line 1077
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isNodeAncestor(Lorg/jaudiotagger/utils/tree/TreeNode;)Z
    .locals 3
    .param p1, "anotherNode"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 427
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 428
    return v0

    .line 431
    :cond_0
    move-object v1, p0

    .line 434
    .local v1, "ancestor":Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_1
    if-ne v1, p1, :cond_2

    .line 435
    const/4 v0, 0x1

    return v0

    .line 437
    :cond_2
    invoke-interface {v1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v2

    move-object v1, v2

    if-nez v2, :cond_1

    .line 439
    return v0
.end method

.method public isNodeChild(Lorg/jaudiotagger/utils/tree/TreeNode;)Z
    .locals 1
    .param p1, "aNode"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 847
    if-nez p1, :cond_0

    .line 848
    const/4 v0, 0x0

    .local v0, "retval":Z
    goto :goto_0

    .line 850
    .end local v0    # "retval":Z
    :cond_0
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 851
    const/4 v0, 0x0

    .restart local v0    # "retval":Z
    goto :goto_0

    .line 853
    .end local v0    # "retval":Z
    :cond_1
    invoke-interface {p1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    if-ne v0, p0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 857
    .restart local v0    # "retval":Z
    :goto_0
    return v0
.end method

.method public isNodeDescendant(Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;)Z
    .locals 1
    .param p1, "anotherNode"    # Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 456
    if-nez p1, :cond_0

    .line 457
    const/4 v0, 0x0

    return v0

    .line 459
    :cond_0
    invoke-virtual {p1, p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isNodeAncestor(Lorg/jaudiotagger/utils/tree/TreeNode;)Z

    move-result v0

    return v0
.end method

.method public isNodeRelated(Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;)Z
    .locals 2
    .param p1, "aNode"    # Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 535
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getRoot()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getRoot()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isNodeSibling(Lorg/jaudiotagger/utils/tree/TreeNode;)Z
    .locals 4
    .param p1, "anotherNode"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 971
    if-nez p1, :cond_0

    .line 972
    const/4 v0, 0x0

    .local v0, "retval":Z
    goto :goto_2

    .line 973
    .end local v0    # "retval":Z
    :cond_0
    if-ne p1, p0, :cond_1

    .line 974
    const/4 v0, 0x1

    .restart local v0    # "retval":Z
    goto :goto_2

    .line 976
    .end local v0    # "retval":Z
    :cond_1
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    .line 977
    .local v0, "myParent":Lorg/jaudiotagger/utils/tree/TreeNode;
    if-eqz v0, :cond_2

    invoke-interface {p1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v1

    if-ne v0, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 979
    .local v1, "retval":Z
    :goto_0
    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v2

    check-cast v2, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;

    .line 980
    invoke-virtual {v2, p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isNodeChild(Lorg/jaudiotagger/utils/tree/TreeNode;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 981
    :cond_3
    new-instance v2, Ljava/lang/Error;

    const-string v3, "sibling has different parent"

    invoke-direct {v2, v3}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v2

    .line 985
    .end local v0    # "myParent":Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_4
    :goto_1
    move v0, v1

    .end local v1    # "retval":Z
    .local v0, "retval":Z
    :goto_2
    return v0
.end method

.method public isRoot()Z
    .locals 1

    .line 670
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public pathFromAncestorEnumeration(Lorg/jaudiotagger/utils/tree/TreeNode;)Ljava/util/Enumeration;
    .locals 1
    .param p1, "ancestor"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 829
    new-instance v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PathBetweenNodesEnumeration;

    invoke-direct {v0, p0, p1, p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PathBetweenNodesEnumeration;-><init>(Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;Lorg/jaudiotagger/utils/tree/TreeNode;Lorg/jaudiotagger/utils/tree/TreeNode;)V

    return-object v0
.end method

.method public postorderEnumeration()Ljava/util/Enumeration;
    .locals 1

    .line 773
    new-instance v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PostorderEnumeration;

    invoke-direct {v0, p0, p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PostorderEnumeration;-><init>(Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;Lorg/jaudiotagger/utils/tree/TreeNode;)V

    return-object v0
.end method

.method public preorderEnumeration()Ljava/util/Enumeration;
    .locals 1

    .line 756
    new-instance v0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PreorderEnumeration;

    invoke-direct {v0, p0, p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode$PreorderEnumeration;-><init>(Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;Lorg/jaudiotagger/utils/tree/TreeNode;)V

    return-object v0
.end method

.method public remove(I)V
    .locals 2
    .param p1, "childIndex"    # I

    .line 200
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 201
    .local v0, "child":Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    iget-object v1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->children:Ljava/util/Vector;

    invoke-virtual {v1, p1}, Ljava/util/Vector;->removeElementAt(I)V

    .line 202
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->setParent(Lorg/jaudiotagger/utils/tree/MutableTreeNode;)V

    .line 203
    return-void
.end method

.method public remove(Lorg/jaudiotagger/utils/tree/MutableTreeNode;)V
    .locals 2
    .param p1, "aChild"    # Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 370
    if-eqz p1, :cond_1

    .line 374
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->isNodeChild(Lorg/jaudiotagger/utils/tree/TreeNode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 377
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getIndex(Lorg/jaudiotagger/utils/tree/TreeNode;)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->remove(I)V

    .line 378
    return-void

    .line 375
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "argument is not a child"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 371
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "argument is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeAllChildren()V
    .locals 1

    .line 385
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_0

    .line 386
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->remove(I)V

    .line 385
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 388
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public removeFromParent()V
    .locals 1

    .line 355
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 356
    .local v0, "parent":Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    if-eqz v0, :cond_0

    .line 357
    invoke-interface {v0, p0}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->remove(Lorg/jaudiotagger/utils/tree/MutableTreeNode;)V

    .line 359
    :cond_0
    return-void
.end method

.method public setAllowsChildren(Z)V
    .locals 1
    .param p1, "allows"    # Z

    .line 304
    iget-boolean v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->allowsChildren:Z

    if-eq p1, v0, :cond_0

    .line 305
    iput-boolean p1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->allowsChildren:Z

    .line 306
    iget-boolean v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->allowsChildren:Z

    if-nez v0, :cond_0

    .line 307
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->removeAllChildren()V

    .line 310
    :cond_0
    return-void
.end method

.method public setParent(Lorg/jaudiotagger/utils/tree/MutableTreeNode;)V
    .locals 0
    .param p1, "newParent"    # Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 215
    iput-object p1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->parent:Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 216
    return-void
.end method

.method public setUserObject(Ljava/lang/Object;)V
    .locals 0
    .param p1, "userObject"    # Ljava/lang/Object;

    .line 330
    iput-object p1, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    .line 331
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1231
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1232
    const/4 v0, 0x0

    return-object v0

    .line 1234
    :cond_0
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultMutableTreeNode;->userObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
