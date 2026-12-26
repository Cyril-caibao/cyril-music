.class public Lorg/jaudiotagger/utils/tree/DefaultTreeModel;
.super Ljava/lang/Object;
.source "DefaultTreeModel.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Lorg/jaudiotagger/utils/tree/TreeModel;


# instance fields
.field protected asksAllowsChildren:Z

.field protected listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

.field protected root:Lorg/jaudiotagger/utils/tree/TreeNode;


# direct methods
.method public constructor <init>(Lorg/jaudiotagger/utils/tree/TreeNode;)V
    .locals 1
    .param p1, "root"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 73
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;-><init>(Lorg/jaudiotagger/utils/tree/TreeNode;Z)V

    .line 74
    return-void
.end method

.method public constructor <init>(Lorg/jaudiotagger/utils/tree/TreeNode;Z)V
    .locals 1
    .param p1, "root"    # Lorg/jaudiotagger/utils/tree/TreeNode;
    .param p2, "asksAllowsChildren"    # Z

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Lorg/jaudiotagger/utils/tree/EventListenerList;

    invoke-direct {v0}, Lorg/jaudiotagger/utils/tree/EventListenerList;-><init>()V

    iput-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    .line 88
    iput-object p1, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 89
    iput-boolean p2, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->asksAllowsChildren:Z

    .line 90
    return-void
.end method

.method private fireTreeStructureChanged(Ljava/lang/Object;Lorg/jaudiotagger/utils/tree/TreePath;)V
    .locals 5
    .param p1, "source"    # Ljava/lang/Object;
    .param p2, "path"    # Lorg/jaudiotagger/utils/tree/TreePath;

    .line 579
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/EventListenerList;->getListenerList()[Ljava/lang/Object;

    move-result-object v0

    .line 580
    .local v0, "listeners":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 583
    .local v1, "e":Lorg/jaudiotagger/utils/tree/TreeModelEvent;
    array-length v2, v0

    add-int/lit8 v2, v2, -0x2

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_2

    .line 584
    aget-object v3, v0, v2

    const-class v4, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    if-ne v3, v4, :cond_1

    .line 586
    if-nez v1, :cond_0

    .line 587
    new-instance v3, Lorg/jaudiotagger/utils/tree/TreeModelEvent;

    invoke-direct {v3, p1, p2}, Lorg/jaudiotagger/utils/tree/TreeModelEvent;-><init>(Ljava/lang/Object;Lorg/jaudiotagger/utils/tree/TreePath;)V

    move-object v1, v3

    .line 588
    :cond_0
    add-int/lit8 v3, v2, 0x1

    aget-object v3, v0, v3

    check-cast v3, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    invoke-interface {v3, v1}, Lorg/jaudiotagger/utils/tree/TreeModelListener;->treeStructureChanged(Lorg/jaudiotagger/utils/tree/TreeModelEvent;)V

    .line 583
    :cond_1
    add-int/lit8 v2, v2, -0x2

    goto :goto_0

    .line 591
    .end local v2    # "i":I
    :cond_2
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

    .line 646
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 648
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    .line 649
    .local v0, "values":Ljava/util/Vector;
    const/4 v1, 0x0

    .line 650
    .local v1, "indexCounter":I
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v2

    .line 652
    .local v2, "maxCounter":I
    if-ge v1, v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 653
    const-string v4, "root"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 654
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jaudiotagger/utils/tree/TreeNode;

    iput-object v3, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 655
    add-int/lit8 v1, v1, 0x1

    .line 657
    :cond_0
    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 2
    .param p1, "s"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 633
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 635
    .local v0, "values":Ljava/util/Vector;
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 637
    iget-object v1, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    instance-of v1, v1, Ljava/io/Serializable;

    if-eqz v1, :cond_0

    .line 638
    const-string v1, "root"

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 639
    iget-object v1, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 641
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 642
    return-void
.end method


# virtual methods
.method public addTreeModelListener(Lorg/jaudiotagger/utils/tree/TreeModelListener;)V
    .locals 2
    .param p1, "l"    # Lorg/jaudiotagger/utils/tree/TreeModelListener;

    .line 414
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    const-class v1, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    invoke-virtual {v0, v1, p1}, Lorg/jaudiotagger/utils/tree/EventListenerList;->add(Ljava/lang/Class;Ljava/util/EventListener;)V

    .line 415
    return-void
.end method

.method public asksAllowsChildren()Z
    .locals 1

    .line 110
    iget-boolean v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->asksAllowsChildren:Z

    return v0
.end method

.method protected fireTreeNodesChanged(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V
    .locals 5
    .param p1, "source"    # Ljava/lang/Object;
    .param p2, "path"    # [Ljava/lang/Object;
    .param p3, "childIndices"    # [I
    .param p4, "children"    # [Ljava/lang/Object;

    .line 459
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/EventListenerList;->getListenerList()[Ljava/lang/Object;

    move-result-object v0

    .line 460
    .local v0, "listeners":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 463
    .local v1, "e":Lorg/jaudiotagger/utils/tree/TreeModelEvent;
    array-length v2, v0

    add-int/lit8 v2, v2, -0x2

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_2

    .line 464
    aget-object v3, v0, v2

    const-class v4, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    if-ne v3, v4, :cond_1

    .line 466
    if-nez v1, :cond_0

    .line 467
    new-instance v3, Lorg/jaudiotagger/utils/tree/TreeModelEvent;

    invoke-direct {v3, p1, p2, p3, p4}, Lorg/jaudiotagger/utils/tree/TreeModelEvent;-><init>(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    move-object v1, v3

    .line 469
    :cond_0
    add-int/lit8 v3, v2, 0x1

    aget-object v3, v0, v3

    check-cast v3, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    invoke-interface {v3, v1}, Lorg/jaudiotagger/utils/tree/TreeModelListener;->treeNodesChanged(Lorg/jaudiotagger/utils/tree/TreeModelEvent;)V

    .line 463
    :cond_1
    add-int/lit8 v2, v2, -0x2

    goto :goto_0

    .line 472
    .end local v2    # "i":I
    :cond_2
    return-void
.end method

.method protected fireTreeNodesInserted(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V
    .locals 5
    .param p1, "source"    # Ljava/lang/Object;
    .param p2, "path"    # [Ljava/lang/Object;
    .param p3, "childIndices"    # [I
    .param p4, "children"    # [Ljava/lang/Object;

    .line 490
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/EventListenerList;->getListenerList()[Ljava/lang/Object;

    move-result-object v0

    .line 491
    .local v0, "listeners":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 494
    .local v1, "e":Lorg/jaudiotagger/utils/tree/TreeModelEvent;
    array-length v2, v0

    add-int/lit8 v2, v2, -0x2

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_2

    .line 495
    aget-object v3, v0, v2

    const-class v4, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    if-ne v3, v4, :cond_1

    .line 497
    if-nez v1, :cond_0

    .line 498
    new-instance v3, Lorg/jaudiotagger/utils/tree/TreeModelEvent;

    invoke-direct {v3, p1, p2, p3, p4}, Lorg/jaudiotagger/utils/tree/TreeModelEvent;-><init>(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    move-object v1, v3

    .line 500
    :cond_0
    add-int/lit8 v3, v2, 0x1

    aget-object v3, v0, v3

    check-cast v3, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    invoke-interface {v3, v1}, Lorg/jaudiotagger/utils/tree/TreeModelListener;->treeNodesInserted(Lorg/jaudiotagger/utils/tree/TreeModelEvent;)V

    .line 494
    :cond_1
    add-int/lit8 v2, v2, -0x2

    goto :goto_0

    .line 503
    .end local v2    # "i":I
    :cond_2
    return-void
.end method

.method protected fireTreeNodesRemoved(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V
    .locals 5
    .param p1, "source"    # Ljava/lang/Object;
    .param p2, "path"    # [Ljava/lang/Object;
    .param p3, "childIndices"    # [I
    .param p4, "children"    # [Ljava/lang/Object;

    .line 521
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/EventListenerList;->getListenerList()[Ljava/lang/Object;

    move-result-object v0

    .line 522
    .local v0, "listeners":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 525
    .local v1, "e":Lorg/jaudiotagger/utils/tree/TreeModelEvent;
    array-length v2, v0

    add-int/lit8 v2, v2, -0x2

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_2

    .line 526
    aget-object v3, v0, v2

    const-class v4, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    if-ne v3, v4, :cond_1

    .line 528
    if-nez v1, :cond_0

    .line 529
    new-instance v3, Lorg/jaudiotagger/utils/tree/TreeModelEvent;

    invoke-direct {v3, p1, p2, p3, p4}, Lorg/jaudiotagger/utils/tree/TreeModelEvent;-><init>(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    move-object v1, v3

    .line 531
    :cond_0
    add-int/lit8 v3, v2, 0x1

    aget-object v3, v0, v3

    check-cast v3, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    invoke-interface {v3, v1}, Lorg/jaudiotagger/utils/tree/TreeModelListener;->treeNodesRemoved(Lorg/jaudiotagger/utils/tree/TreeModelEvent;)V

    .line 525
    :cond_1
    add-int/lit8 v2, v2, -0x2

    goto :goto_0

    .line 534
    .end local v2    # "i":I
    :cond_2
    return-void
.end method

.method protected fireTreeStructureChanged(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V
    .locals 5
    .param p1, "source"    # Ljava/lang/Object;
    .param p2, "path"    # [Ljava/lang/Object;
    .param p3, "childIndices"    # [I
    .param p4, "children"    # [Ljava/lang/Object;

    .line 552
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    invoke-virtual {v0}, Lorg/jaudiotagger/utils/tree/EventListenerList;->getListenerList()[Ljava/lang/Object;

    move-result-object v0

    .line 553
    .local v0, "listeners":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 556
    .local v1, "e":Lorg/jaudiotagger/utils/tree/TreeModelEvent;
    array-length v2, v0

    add-int/lit8 v2, v2, -0x2

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_2

    .line 557
    aget-object v3, v0, v2

    const-class v4, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    if-ne v3, v4, :cond_1

    .line 559
    if-nez v1, :cond_0

    .line 560
    new-instance v3, Lorg/jaudiotagger/utils/tree/TreeModelEvent;

    invoke-direct {v3, p1, p2, p3, p4}, Lorg/jaudiotagger/utils/tree/TreeModelEvent;-><init>(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    move-object v1, v3

    .line 562
    :cond_0
    add-int/lit8 v3, v2, 0x1

    aget-object v3, v0, v3

    check-cast v3, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    invoke-interface {v3, v1}, Lorg/jaudiotagger/utils/tree/TreeModelListener;->treeStructureChanged(Lorg/jaudiotagger/utils/tree/TreeModelEvent;)V

    .line 556
    :cond_1
    add-int/lit8 v2, v2, -0x2

    goto :goto_0

    .line 565
    .end local v2    # "i":I
    :cond_2
    return-void
.end method

.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 1
    .param p1, "parent"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 163
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/utils/tree/TreeNode;

    invoke-interface {v0, p2}, Lorg/jaudiotagger/utils/tree/TreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    return-object v0
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 1
    .param p1, "parent"    # Ljava/lang/Object;

    .line 175
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/utils/tree/TreeNode;

    invoke-interface {v0}, Lorg/jaudiotagger/utils/tree/TreeNode;->getChildCount()I

    move-result v0

    return v0
.end method

.method public getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2
    .param p1, "parent"    # Ljava/lang/Object;
    .param p2, "child"    # Ljava/lang/Object;

    .line 147
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 149
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/utils/tree/TreeNode;

    move-object v1, p2

    check-cast v1, Lorg/jaudiotagger/utils/tree/TreeNode;

    invoke-interface {v0, v1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getIndex(Lorg/jaudiotagger/utils/tree/TreeNode;)I

    move-result v0

    return v0

    .line 148
    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method public getListeners(Ljava/lang/Class;)[Ljava/util/EventListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/EventListener;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 628
    .local p1, "listenerType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    invoke-virtual {v0, p1}, Lorg/jaudiotagger/utils/tree/EventListenerList;->getListeners(Ljava/lang/Class;)[Ljava/util/EventListener;

    move-result-object v0

    return-object v0
.end method

.method public getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;)[Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 1
    .param p1, "aNode"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 364
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;I)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    return-object v0
.end method

.method protected getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;I)[Lorg/jaudiotagger/utils/tree/TreeNode;
    .locals 2
    .param p1, "aNode"    # Lorg/jaudiotagger/utils/tree/TreeNode;
    .param p2, "depth"    # I

    .line 387
    if-nez p1, :cond_1

    .line 388
    if-nez p2, :cond_0

    .line 389
    const/4 v0, 0x0

    return-object v0

    .line 391
    :cond_0
    new-array v0, p2, [Lorg/jaudiotagger/utils/tree/TreeNode;

    .local v0, "retNodes":[Lorg/jaudiotagger/utils/tree/TreeNode;
    goto :goto_1

    .line 393
    .end local v0    # "retNodes":[Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_1
    add-int/lit8 p2, p2, 0x1

    .line 394
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    if-ne p1, v0, :cond_2

    .line 395
    new-array v0, p2, [Lorg/jaudiotagger/utils/tree/TreeNode;

    .restart local v0    # "retNodes":[Lorg/jaudiotagger/utils/tree/TreeNode;
    goto :goto_0

    .line 397
    .end local v0    # "retNodes":[Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_2
    invoke-interface {p1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;I)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    .line 398
    .restart local v0    # "retNodes":[Lorg/jaudiotagger/utils/tree/TreeNode;
    :goto_0
    array-length v1, v0

    sub-int/2addr v1, p2

    aput-object p1, v0, v1

    .line 400
    :goto_1
    return-object v0
.end method

.method public getRoot()Ljava/lang/Object;
    .locals 1

    .line 134
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    return-object v0
.end method

.method public getTreeModelListeners()[Lorg/jaudiotagger/utils/tree/TreeModelListener;
    .locals 2

    .line 439
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    const-class v1, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    invoke-virtual {v0, v1}, Lorg/jaudiotagger/utils/tree/EventListenerList;->getListeners(Ljava/lang/Class;)[Ljava/util/EventListener;

    move-result-object v0

    check-cast v0, [Lorg/jaudiotagger/utils/tree/TreeModelListener;

    return-object v0
.end method

.method public insertNodeInto(Lorg/jaudiotagger/utils/tree/MutableTreeNode;Lorg/jaudiotagger/utils/tree/MutableTreeNode;I)V
    .locals 2
    .param p1, "newChild"    # Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    .param p2, "parent"    # Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    .param p3, "index"    # I

    .line 224
    invoke-interface {p2, p1, p3}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->insert(Lorg/jaudiotagger/utils/tree/MutableTreeNode;I)V

    .line 226
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 228
    .local v0, "newIndexs":[I
    const/4 v1, 0x0

    aput p3, v0, v1

    .line 229
    invoke-virtual {p0, p2, v0}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->nodesWereInserted(Lorg/jaudiotagger/utils/tree/TreeNode;[I)V

    .line 230
    return-void
.end method

.method public isLeaf(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "node"    # Ljava/lang/Object;

    .line 189
    iget-boolean v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->asksAllowsChildren:Z

    if-eqz v0, :cond_0

    .line 190
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/utils/tree/TreeNode;

    invoke-interface {v0}, Lorg/jaudiotagger/utils/tree/TreeNode;->getAllowsChildren()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 191
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/jaudiotagger/utils/tree/TreeNode;

    invoke-interface {v0}, Lorg/jaudiotagger/utils/tree/TreeNode;->isLeaf()Z

    move-result v0

    return v0
.end method

.method public nodeChanged(Lorg/jaudiotagger/utils/tree/TreeNode;)V
    .locals 4
    .param p1, "node"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 258
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    .line 259
    invoke-interface {p1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    .line 261
    .local v0, "parent":Lorg/jaudiotagger/utils/tree/TreeNode;
    if-eqz v0, :cond_0

    .line 262
    invoke-interface {v0, p1}, Lorg/jaudiotagger/utils/tree/TreeNode;->getIndex(Lorg/jaudiotagger/utils/tree/TreeNode;)I

    move-result v1

    .line 263
    .local v1, "anIndex":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 264
    const/4 v2, 0x1

    new-array v2, v2, [I

    .line 266
    .local v2, "cIndexs":[I
    const/4 v3, 0x0

    aput v1, v2, v3

    .line 267
    invoke-virtual {p0, v0, v2}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->nodesChanged(Lorg/jaudiotagger/utils/tree/TreeNode;[I)V

    goto :goto_0

    .line 269
    .end local v1    # "anIndex":I
    .end local v2    # "cIndexs":[I
    :cond_0
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getRoot()Ljava/lang/Object;

    move-result-object v1

    if-ne p1, v1, :cond_1

    .line 270
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->nodesChanged(Lorg/jaudiotagger/utils/tree/TreeNode;[I)V

    goto :goto_1

    .line 269
    :cond_1
    :goto_0
    nop

    .line 273
    .end local v0    # "parent":Lorg/jaudiotagger/utils/tree/TreeNode;
    :cond_2
    :goto_1
    return-void
.end method

.method public nodeStructureChanged(Lorg/jaudiotagger/utils/tree/TreeNode;)V
    .locals 2
    .param p1, "node"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 350
    if-eqz p1, :cond_0

    .line 351
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p0, v0, v1, v1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->fireTreeStructureChanged(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    .line 353
    :cond_0
    return-void
.end method

.method public nodesChanged(Lorg/jaudiotagger/utils/tree/TreeNode;[I)V
    .locals 4
    .param p1, "node"    # Lorg/jaudiotagger/utils/tree/TreeNode;
    .param p2, "childIndices"    # [I

    .line 325
    if-eqz p1, :cond_3

    .line 326
    if-eqz p2, :cond_1

    .line 327
    array-length v0, p2

    .line 329
    .local v0, "cCount":I
    if-lez v0, :cond_2

    .line 330
    new-array v1, v0, [Ljava/lang/Object;

    .line 332
    .local v1, "cChildren":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "counter":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 333
    aget v3, p2, v2

    .line 334
    invoke-interface {p1, v3}, Lorg/jaudiotagger/utils/tree/TreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v3

    aput-object v3, v1, v2

    .line 332
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 335
    .end local v2    # "counter":I
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v2

    invoke-virtual {p0, p0, v2, p2, v1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->fireTreeNodesChanged(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    goto :goto_1

    .line 338
    .end local v0    # "cCount":I
    .end local v1    # "cChildren":[Ljava/lang/Object;
    :cond_1
    invoke-virtual {p0}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getRoot()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 339
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p0, v0, v1, v1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->fireTreeNodesChanged(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    goto :goto_2

    .line 338
    :cond_2
    :goto_1
    nop

    .line 342
    :cond_3
    :goto_2
    return-void
.end method

.method public nodesWereInserted(Lorg/jaudiotagger/utils/tree/TreeNode;[I)V
    .locals 4
    .param p1, "node"    # Lorg/jaudiotagger/utils/tree/TreeNode;
    .param p2, "childIndices"    # [I

    .line 294
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    array-length v0, p2

    if-lez v0, :cond_1

    .line 296
    array-length v0, p2

    .line 297
    .local v0, "cCount":I
    new-array v1, v0, [Ljava/lang/Object;

    .line 299
    .local v1, "newChildren":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "counter":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 300
    aget v3, p2, v2

    invoke-interface {p1, v3}, Lorg/jaudiotagger/utils/tree/TreeNode;->getChildAt(I)Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v3

    aput-object v3, v1, v2

    .line 299
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 301
    .end local v2    # "counter":I
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v2

    invoke-virtual {p0, p0, v2, p2, v1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->fireTreeNodesInserted(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    .line 304
    .end local v0    # "cCount":I
    .end local v1    # "newChildren":[Ljava/lang/Object;
    :cond_1
    return-void
.end method

.method public nodesWereRemoved(Lorg/jaudiotagger/utils/tree/TreeNode;[I[Ljava/lang/Object;)V
    .locals 1
    .param p1, "node"    # Lorg/jaudiotagger/utils/tree/TreeNode;
    .param p2, "childIndices"    # [I
    .param p3, "removedChildren"    # [Ljava/lang/Object;

    .line 314
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 315
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    invoke-virtual {p0, p0, v0, p2, p3}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->fireTreeNodesRemoved(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    .line 318
    :cond_0
    return-void
.end method

.method public reload()V
    .locals 1

    .line 200
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    invoke-virtual {p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->reload(Lorg/jaudiotagger/utils/tree/TreeNode;)V

    .line 201
    return-void
.end method

.method public reload(Lorg/jaudiotagger/utils/tree/TreeNode;)V
    .locals 2
    .param p1, "node"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 283
    if-eqz p1, :cond_0

    .line 284
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->getPathToRoot(Lorg/jaudiotagger/utils/tree/TreeNode;)[Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p0, v0, v1, v1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->fireTreeStructureChanged(Ljava/lang/Object;[Ljava/lang/Object;[I[Ljava/lang/Object;)V

    .line 286
    :cond_0
    return-void
.end method

.method public removeNodeFromParent(Lorg/jaudiotagger/utils/tree/MutableTreeNode;)V
    .locals 5
    .param p1, "node"    # Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 239
    invoke-interface {p1}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->getParent()Lorg/jaudiotagger/utils/tree/TreeNode;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 241
    .local v0, "parent":Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    if-eqz v0, :cond_0

    .line 244
    const/4 v1, 0x1

    new-array v2, v1, [I

    .line 245
    .local v2, "childIndex":[I
    new-array v1, v1, [Ljava/lang/Object;

    .line 247
    .local v1, "removedArray":[Ljava/lang/Object;
    invoke-interface {v0, p1}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->getIndex(Lorg/jaudiotagger/utils/tree/TreeNode;)I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    .line 248
    aget v3, v2, v4

    invoke-interface {v0, v3}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->remove(I)V

    .line 249
    aput-object p1, v1, v4

    .line 250
    invoke-virtual {p0, v0, v2, v1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->nodesWereRemoved(Lorg/jaudiotagger/utils/tree/TreeNode;[I[Ljava/lang/Object;)V

    .line 251
    return-void

    .line 242
    .end local v1    # "removedArray":[Ljava/lang/Object;
    .end local v2    # "childIndex":[I
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "node does not have a parent."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public removeTreeModelListener(Lorg/jaudiotagger/utils/tree/TreeModelListener;)V
    .locals 2
    .param p1, "l"    # Lorg/jaudiotagger/utils/tree/TreeModelListener;

    .line 424
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->listenerList:Lorg/jaudiotagger/utils/tree/EventListenerList;

    const-class v1, Lorg/jaudiotagger/utils/tree/TreeModelListener;

    invoke-virtual {v0, v1, p1}, Lorg/jaudiotagger/utils/tree/EventListenerList;->remove(Ljava/lang/Class;Ljava/util/EventListener;)V

    .line 425
    return-void
.end method

.method public setAsksAllowsChildren(Z)V
    .locals 0
    .param p1, "newValue"    # Z

    .line 98
    iput-boolean p1, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->asksAllowsChildren:Z

    .line 99
    return-void
.end method

.method public setRoot(Lorg/jaudiotagger/utils/tree/TreeNode;)V
    .locals 2
    .param p1, "root"    # Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 118
    iget-object v0, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 119
    .local v0, "oldRoot":Ljava/lang/Object;
    iput-object p1, p0, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->root:Lorg/jaudiotagger/utils/tree/TreeNode;

    .line 120
    if-nez p1, :cond_0

    if-eqz v0, :cond_0

    .line 121
    const/4 v1, 0x0

    invoke-direct {p0, p0, v1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->fireTreeStructureChanged(Ljava/lang/Object;Lorg/jaudiotagger/utils/tree/TreePath;)V

    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->nodeStructureChanged(Lorg/jaudiotagger/utils/tree/TreeNode;)V

    .line 125
    :goto_0
    return-void
.end method

.method public valueForPathChanged(Lorg/jaudiotagger/utils/tree/TreePath;Ljava/lang/Object;)V
    .locals 1
    .param p1, "path"    # Lorg/jaudiotagger/utils/tree/TreePath;
    .param p2, "newValue"    # Ljava/lang/Object;

    .line 210
    invoke-virtual {p1}, Lorg/jaudiotagger/utils/tree/TreePath;->getLastPathComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jaudiotagger/utils/tree/MutableTreeNode;

    .line 212
    .local v0, "aNode":Lorg/jaudiotagger/utils/tree/MutableTreeNode;
    invoke-interface {v0, p2}, Lorg/jaudiotagger/utils/tree/MutableTreeNode;->setUserObject(Ljava/lang/Object;)V

    .line 213
    invoke-virtual {p0, v0}, Lorg/jaudiotagger/utils/tree/DefaultTreeModel;->nodeChanged(Lorg/jaudiotagger/utils/tree/TreeNode;)V

    .line 214
    return-void
.end method
