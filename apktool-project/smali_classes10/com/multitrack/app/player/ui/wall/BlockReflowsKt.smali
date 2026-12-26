.class public final Lcom/multitrack/app/player/ui/wall/BlockReflowsKt;
.super Ljava/lang/Object;
.source "BlockReflows.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\"&\u0010\u0000\u001a\u0014\u0012\u0010\u0012\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00020\u00010\u00010\u0001X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0003\u0010\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "BLOCK_REFLOWS",
        "",
        "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
        "getBLOCK_REFLOWS",
        "()Ljava/util/List;",
        "app_debug"
    }
    k = 0x2
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final BLOCK_REFLOWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 12
    nop

    .line 13
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/util/List;

    .line 14
    const/16 v2, 0xc

    new-array v3, v2, [Ljava/util/List;

    .line 15
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    const/4 v6, 0x0

    const/4 v7, 0x6

    invoke-direct {v5, v6, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 16
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/4 v8, 0x1

    aput-object v5, v4, v8

    .line 15
    nop

    .line 17
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    const/16 v9, 0xa

    const/4 v10, 0x2

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 15
    nop

    .line 18
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/4 v11, 0x3

    aput-object v5, v4, v11

    .line 15
    nop

    .line 19
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 15
    nop

    .line 20
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/4 v12, 0x5

    aput-object v5, v4, v12

    .line 15
    nop

    .line 21
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 15
    nop

    .line 22
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/4 v13, 0x7

    aput-object v5, v4, v13

    .line 15
    nop

    .line 23
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/16 v14, 0x8

    aput-object v5, v4, v14

    .line 15
    nop

    .line 24
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/16 v15, 0x9

    aput-object v5, v4, v15

    .line 15
    nop

    .line 25
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 15
    nop

    .line 26
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/16 v16, 0xb

    aput-object v5, v4, v16

    .line 15
    nop

    .line 14
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v6

    .line 29
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 30
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v11, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 29
    nop

    .line 31
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 29
    nop

    .line 32
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 29
    nop

    .line 33
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v10, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 29
    nop

    .line 34
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 29
    nop

    .line 35
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v11, v7, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 29
    nop

    .line 36
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 29
    nop

    .line 37
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 29
    nop

    .line 38
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 29
    nop

    .line 39
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 29
    nop

    .line 40
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v0, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 29
    nop

    .line 28
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v8

    .line 14
    nop

    .line 43
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 44
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v11, v6, v11, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 43
    nop

    .line 45
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 43
    nop

    .line 46
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 43
    nop

    .line 47
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 43
    nop

    .line 48
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 43
    nop

    .line 49
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 43
    nop

    .line 50
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 43
    nop

    .line 51
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 43
    nop

    .line 52
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 43
    nop

    .line 53
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 43
    nop

    .line 54
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 43
    nop

    .line 42
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v10

    .line 14
    nop

    .line 57
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 58
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 57
    nop

    .line 59
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 57
    nop

    .line 60
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 57
    nop

    .line 61
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 57
    nop

    .line 62
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 57
    nop

    .line 63
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 57
    nop

    .line 64
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 57
    nop

    .line 65
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 57
    nop

    .line 66
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 57
    nop

    .line 67
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 57
    nop

    .line 68
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 57
    nop

    .line 56
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v11

    .line 14
    nop

    .line 71
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 72
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v11, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 71
    nop

    .line 73
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 71
    nop

    .line 74
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 71
    nop

    .line 75
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 71
    nop

    .line 76
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 71
    nop

    .line 77
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 71
    nop

    .line 78
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 71
    nop

    .line 79
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 71
    nop

    .line 80
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 71
    nop

    .line 81
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v13, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 71
    nop

    .line 82
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 71
    nop

    .line 70
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v0

    .line 14
    nop

    .line 85
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 86
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v12, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 85
    nop

    .line 87
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 85
    nop

    .line 88
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v11, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 85
    nop

    .line 89
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 85
    nop

    .line 90
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 85
    nop

    .line 91
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 85
    nop

    .line 92
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 85
    nop

    .line 93
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 85
    nop

    .line 94
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 85
    nop

    .line 95
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 85
    nop

    .line 96
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 85
    nop

    .line 84
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v12

    .line 14
    nop

    .line 99
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 100
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 99
    nop

    .line 101
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 99
    nop

    .line 102
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 99
    nop

    .line 103
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 99
    nop

    .line 104
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 99
    nop

    .line 105
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 99
    nop

    .line 106
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 99
    nop

    .line 107
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 99
    nop

    .line 108
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 99
    nop

    .line 109
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v13, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 99
    nop

    .line 110
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 99
    nop

    .line 98
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v7

    .line 14
    nop

    .line 113
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 114
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 113
    nop

    .line 115
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 113
    nop

    .line 116
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 113
    nop

    .line 117
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 113
    nop

    .line 118
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 113
    nop

    .line 119
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 113
    nop

    .line 120
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 113
    nop

    .line 121
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 113
    nop

    .line 122
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 113
    nop

    .line 123
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 113
    nop

    .line 124
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 113
    nop

    .line 112
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v13

    .line 14
    nop

    .line 127
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 128
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 127
    nop

    .line 129
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 127
    nop

    .line 130
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 127
    nop

    .line 131
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 127
    nop

    .line 132
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 127
    nop

    .line 133
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 127
    nop

    .line 134
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 127
    nop

    .line 135
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 127
    nop

    .line 136
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 127
    nop

    .line 137
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 127
    nop

    .line 138
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v13, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 127
    nop

    .line 126
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v14

    .line 14
    nop

    .line 141
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 142
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 141
    nop

    .line 143
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 141
    nop

    .line 144
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 141
    nop

    .line 145
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 141
    nop

    .line 146
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 141
    nop

    .line 147
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 141
    nop

    .line 148
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 141
    nop

    .line 149
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 141
    nop

    .line 150
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 141
    nop

    .line 151
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 141
    nop

    .line 152
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 141
    nop

    .line 140
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v15

    .line 14
    nop

    .line 155
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 156
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 155
    nop

    .line 157
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 155
    nop

    .line 158
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 155
    nop

    .line 159
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 155
    nop

    .line 160
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 155
    nop

    .line 161
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 155
    nop

    .line 162
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 155
    nop

    .line 163
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 155
    nop

    .line 164
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 155
    nop

    .line 165
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 155
    nop

    .line 166
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 155
    nop

    .line 154
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v9

    .line 14
    nop

    .line 169
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 170
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 169
    nop

    .line 171
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 169
    nop

    .line 172
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 169
    nop

    .line 173
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 169
    nop

    .line 174
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 169
    nop

    .line 175
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 169
    nop

    .line 176
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 169
    nop

    .line 177
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 169
    nop

    .line 178
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 169
    nop

    .line 179
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 169
    nop

    .line 180
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 169
    nop

    .line 168
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v16

    .line 14
    nop

    .line 13
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    aput-object v3, v1, v6

    .line 184
    new-array v3, v2, [Ljava/util/List;

    .line 185
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 186
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 185
    nop

    .line 187
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 185
    nop

    .line 188
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 185
    nop

    .line 189
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 185
    nop

    .line 190
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 185
    nop

    .line 191
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 185
    nop

    .line 192
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 185
    nop

    .line 193
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 185
    nop

    .line 194
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 185
    nop

    .line 195
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 185
    nop

    .line 196
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 185
    nop

    .line 184
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v6

    .line 199
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 200
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 199
    nop

    .line 201
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 199
    nop

    .line 202
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 199
    nop

    .line 203
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 199
    nop

    .line 204
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 199
    nop

    .line 205
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 199
    nop

    .line 206
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 199
    nop

    .line 207
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 199
    nop

    .line 208
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 199
    nop

    .line 209
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 199
    nop

    .line 210
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 199
    nop

    .line 198
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v8

    .line 184
    nop

    .line 213
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 214
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 213
    nop

    .line 215
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 213
    nop

    .line 216
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 213
    nop

    .line 217
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v11, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 213
    nop

    .line 218
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 213
    nop

    .line 219
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 213
    nop

    .line 220
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 213
    nop

    .line 221
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 213
    nop

    .line 222
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 213
    nop

    .line 223
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 213
    nop

    .line 224
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 213
    nop

    .line 212
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v10

    .line 184
    nop

    .line 227
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 228
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 227
    nop

    .line 229
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 227
    nop

    .line 230
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 227
    nop

    .line 231
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v11, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 227
    nop

    .line 232
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 227
    nop

    .line 233
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 227
    nop

    .line 234
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 227
    nop

    .line 235
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 227
    nop

    .line 236
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 227
    nop

    .line 237
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 227
    nop

    .line 238
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 227
    nop

    .line 226
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v11

    .line 184
    nop

    .line 241
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 242
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 241
    nop

    .line 243
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 241
    nop

    .line 244
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 241
    nop

    .line 245
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 241
    nop

    .line 246
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 241
    nop

    .line 247
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 241
    nop

    .line 248
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 241
    nop

    .line 249
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 241
    nop

    .line 250
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 241
    nop

    .line 251
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 241
    nop

    .line 252
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 241
    nop

    .line 240
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v0

    .line 184
    nop

    .line 255
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 256
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 255
    nop

    .line 257
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 255
    nop

    .line 258
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 255
    nop

    .line 259
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 255
    nop

    .line 260
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 255
    nop

    .line 261
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 255
    nop

    .line 262
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 255
    nop

    .line 263
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 255
    nop

    .line 264
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 255
    nop

    .line 265
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 255
    nop

    .line 266
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 255
    nop

    .line 254
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v12

    .line 184
    nop

    .line 269
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 270
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 269
    nop

    .line 271
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 269
    nop

    .line 272
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 269
    nop

    .line 273
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 269
    nop

    .line 274
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 269
    nop

    .line 275
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 269
    nop

    .line 276
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 269
    nop

    .line 277
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 269
    nop

    .line 278
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 269
    nop

    .line 279
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 269
    nop

    .line 280
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 269
    nop

    .line 268
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v7

    .line 184
    nop

    .line 283
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 284
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 283
    nop

    .line 285
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 283
    nop

    .line 286
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 283
    nop

    .line 287
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 283
    nop

    .line 288
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 283
    nop

    .line 289
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 283
    nop

    .line 290
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 283
    nop

    .line 291
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 283
    nop

    .line 292
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 283
    nop

    .line 293
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 283
    nop

    .line 294
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 283
    nop

    .line 282
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v13

    .line 184
    nop

    .line 297
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 298
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 297
    nop

    .line 299
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 297
    nop

    .line 300
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 297
    nop

    .line 301
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 297
    nop

    .line 302
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 297
    nop

    .line 303
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 297
    nop

    .line 304
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 297
    nop

    .line 305
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 297
    nop

    .line 306
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v11, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 297
    nop

    .line 307
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 297
    nop

    .line 308
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 297
    nop

    .line 296
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v14

    .line 184
    nop

    .line 311
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 312
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 311
    nop

    .line 313
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 311
    nop

    .line 314
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 311
    nop

    .line 315
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 311
    nop

    .line 316
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 311
    nop

    .line 317
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 311
    nop

    .line 318
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 311
    nop

    .line 319
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 311
    nop

    .line 320
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 311
    nop

    .line 321
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 311
    nop

    .line 322
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 311
    nop

    .line 310
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v15

    .line 184
    nop

    .line 325
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 326
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 325
    nop

    .line 327
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 325
    nop

    .line 328
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 325
    nop

    .line 329
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v11, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 325
    nop

    .line 330
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 325
    nop

    .line 331
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 325
    nop

    .line 332
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 325
    nop

    .line 333
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 325
    nop

    .line 334
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 325
    nop

    .line 335
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 325
    nop

    .line 336
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 325
    nop

    .line 324
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v9

    .line 184
    nop

    .line 339
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 340
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 339
    nop

    .line 341
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 339
    nop

    .line 342
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 339
    nop

    .line 343
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 339
    nop

    .line 344
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 339
    nop

    .line 345
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 339
    nop

    .line 346
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 339
    nop

    .line 347
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 339
    nop

    .line 348
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 339
    nop

    .line 349
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 339
    nop

    .line 350
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 339
    nop

    .line 338
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v16

    .line 184
    nop

    .line 183
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    aput-object v3, v1, v8

    .line 13
    nop

    .line 354
    new-array v3, v2, [Ljava/util/List;

    .line 355
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 356
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 355
    nop

    .line 357
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 355
    nop

    .line 358
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 355
    nop

    .line 359
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 355
    nop

    .line 360
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 355
    nop

    .line 361
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 355
    nop

    .line 362
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 355
    nop

    .line 363
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 355
    nop

    .line 364
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 355
    nop

    .line 365
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 355
    nop

    .line 366
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 355
    nop

    .line 354
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v6

    .line 369
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 370
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 369
    nop

    .line 371
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 369
    nop

    .line 372
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 369
    nop

    .line 373
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 369
    nop

    .line 374
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 369
    nop

    .line 375
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 369
    nop

    .line 376
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 369
    nop

    .line 377
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 369
    nop

    .line 378
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 369
    nop

    .line 379
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 369
    nop

    .line 380
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 369
    nop

    .line 368
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v8

    .line 354
    nop

    .line 383
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 384
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 383
    nop

    .line 385
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 383
    nop

    .line 386
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 383
    nop

    .line 387
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 383
    nop

    .line 388
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 383
    nop

    .line 389
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 383
    nop

    .line 390
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 383
    nop

    .line 391
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 383
    nop

    .line 392
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 383
    nop

    .line 393
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 383
    nop

    .line 394
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 383
    nop

    .line 382
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v10

    .line 354
    nop

    .line 397
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 398
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 397
    nop

    .line 399
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 397
    nop

    .line 400
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 397
    nop

    .line 401
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 397
    nop

    .line 402
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 397
    nop

    .line 403
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 397
    nop

    .line 404
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 397
    nop

    .line 405
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 397
    nop

    .line 406
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 397
    nop

    .line 407
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 397
    nop

    .line 408
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 397
    nop

    .line 396
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v11

    .line 354
    nop

    .line 411
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 412
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 411
    nop

    .line 413
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 411
    nop

    .line 414
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 411
    nop

    .line 415
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 411
    nop

    .line 416
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 411
    nop

    .line 417
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 411
    nop

    .line 418
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 411
    nop

    .line 419
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 411
    nop

    .line 420
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 411
    nop

    .line 421
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 411
    nop

    .line 422
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 411
    nop

    .line 410
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v0

    .line 354
    nop

    .line 425
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 426
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 425
    nop

    .line 427
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 425
    nop

    .line 428
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 425
    nop

    .line 429
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 425
    nop

    .line 430
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 425
    nop

    .line 431
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 425
    nop

    .line 432
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 425
    nop

    .line 433
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 425
    nop

    .line 434
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 425
    nop

    .line 435
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 425
    nop

    .line 436
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 425
    nop

    .line 424
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v12

    .line 354
    nop

    .line 439
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 440
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 439
    nop

    .line 441
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 439
    nop

    .line 442
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 439
    nop

    .line 443
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 439
    nop

    .line 444
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 439
    nop

    .line 445
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 439
    nop

    .line 446
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 439
    nop

    .line 447
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 439
    nop

    .line 448
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 439
    nop

    .line 449
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 439
    nop

    .line 450
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 439
    nop

    .line 438
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v7

    .line 354
    nop

    .line 453
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 454
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 453
    nop

    .line 455
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 453
    nop

    .line 456
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 453
    nop

    .line 457
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 453
    nop

    .line 458
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 453
    nop

    .line 459
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 453
    nop

    .line 460
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 453
    nop

    .line 461
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 453
    nop

    .line 462
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 453
    nop

    .line 463
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 453
    nop

    .line 464
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 453
    nop

    .line 452
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v13

    .line 354
    nop

    .line 467
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 468
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 467
    nop

    .line 469
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 467
    nop

    .line 470
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 467
    nop

    .line 471
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 467
    nop

    .line 472
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 467
    nop

    .line 473
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 467
    nop

    .line 474
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 467
    nop

    .line 475
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 467
    nop

    .line 476
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 467
    nop

    .line 477
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 467
    nop

    .line 478
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 467
    nop

    .line 466
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v14

    .line 354
    nop

    .line 481
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 482
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 481
    nop

    .line 483
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 481
    nop

    .line 484
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 481
    nop

    .line 485
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 481
    nop

    .line 486
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 481
    nop

    .line 487
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 481
    nop

    .line 488
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 481
    nop

    .line 489
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 481
    nop

    .line 490
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 481
    nop

    .line 491
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 481
    nop

    .line 492
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 481
    nop

    .line 480
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v15

    .line 354
    nop

    .line 495
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 496
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 495
    nop

    .line 497
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 495
    nop

    .line 498
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 495
    nop

    .line 499
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 495
    nop

    .line 500
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 495
    nop

    .line 501
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 495
    nop

    .line 502
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 495
    nop

    .line 503
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 495
    nop

    .line 504
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 495
    nop

    .line 505
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 495
    nop

    .line 506
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 495
    nop

    .line 494
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v9

    .line 354
    nop

    .line 509
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 510
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 509
    nop

    .line 511
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 509
    nop

    .line 512
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 509
    nop

    .line 513
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 509
    nop

    .line 514
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 509
    nop

    .line 515
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 509
    nop

    .line 516
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 509
    nop

    .line 517
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 509
    nop

    .line 518
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 509
    nop

    .line 519
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 509
    nop

    .line 520
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 509
    nop

    .line 508
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v16

    .line 354
    nop

    .line 353
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    aput-object v3, v1, v10

    .line 13
    nop

    .line 524
    new-array v3, v2, [Ljava/util/List;

    .line 525
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 526
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 525
    nop

    .line 527
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 525
    nop

    .line 528
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 525
    nop

    .line 529
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 525
    nop

    .line 530
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 525
    nop

    .line 531
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 525
    nop

    .line 532
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 525
    nop

    .line 533
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 525
    nop

    .line 534
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 525
    nop

    .line 535
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 525
    nop

    .line 536
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 525
    nop

    .line 524
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v6

    .line 539
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 540
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 539
    nop

    .line 541
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 539
    nop

    .line 542
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v11, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 539
    nop

    .line 543
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 539
    nop

    .line 544
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 539
    nop

    .line 545
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 539
    nop

    .line 546
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 539
    nop

    .line 547
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 539
    nop

    .line 548
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 539
    nop

    .line 549
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 539
    nop

    .line 550
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 539
    nop

    .line 538
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v8

    .line 524
    nop

    .line 553
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 554
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 553
    nop

    .line 555
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 553
    nop

    .line 556
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 553
    nop

    .line 557
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 553
    nop

    .line 558
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 553
    nop

    .line 559
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 553
    nop

    .line 560
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 553
    nop

    .line 561
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 553
    nop

    .line 562
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 553
    nop

    .line 563
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 553
    nop

    .line 564
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 553
    nop

    .line 552
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v10

    .line 524
    nop

    .line 567
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 568
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 567
    nop

    .line 569
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 567
    nop

    .line 570
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 567
    nop

    .line 571
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v13, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 567
    nop

    .line 572
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 567
    nop

    .line 573
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 567
    nop

    .line 574
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 567
    nop

    .line 575
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 567
    nop

    .line 576
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v7, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 567
    nop

    .line 577
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 567
    nop

    .line 578
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 567
    nop

    .line 566
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v11

    .line 524
    nop

    .line 581
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 582
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 581
    nop

    .line 583
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 581
    nop

    .line 584
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v13, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 581
    nop

    .line 585
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 581
    nop

    .line 586
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 581
    nop

    .line 587
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 581
    nop

    .line 588
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 581
    nop

    .line 589
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 581
    nop

    .line 590
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v7, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 581
    nop

    .line 591
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 581
    nop

    .line 592
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v7, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 581
    nop

    .line 580
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v0

    .line 524
    nop

    .line 595
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v11, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 596
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 595
    nop

    .line 597
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v12, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 595
    nop

    .line 598
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 595
    nop

    .line 599
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v15, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 595
    nop

    .line 600
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 595
    nop

    .line 601
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v13, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 595
    nop

    .line 602
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 595
    nop

    .line 603
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 595
    nop

    .line 604
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v10, v10, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 595
    nop

    .line 605
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 595
    nop

    .line 606
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 595
    nop

    .line 594
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v12

    .line 524
    nop

    .line 609
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 610
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 609
    nop

    .line 611
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 609
    nop

    .line 612
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 609
    nop

    .line 613
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 609
    nop

    .line 614
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 609
    nop

    .line 615
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 609
    nop

    .line 616
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 609
    nop

    .line 617
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 609
    nop

    .line 618
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 609
    nop

    .line 619
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 609
    nop

    .line 620
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 609
    nop

    .line 608
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v7

    .line 524
    nop

    .line 623
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 624
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 623
    nop

    .line 625
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 623
    nop

    .line 626
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v13, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 623
    nop

    .line 627
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 623
    nop

    .line 628
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 623
    nop

    .line 629
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 623
    nop

    .line 630
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 623
    nop

    .line 631
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 623
    nop

    .line 632
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 623
    nop

    .line 633
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 623
    nop

    .line 634
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 623
    nop

    .line 622
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v13

    .line 524
    nop

    .line 637
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 638
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 637
    nop

    .line 639
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v6, v7, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 637
    nop

    .line 640
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 637
    nop

    .line 641
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 637
    nop

    .line 642
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 637
    nop

    .line 643
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 637
    nop

    .line 644
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 637
    nop

    .line 645
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 637
    nop

    .line 646
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 637
    nop

    .line 647
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 637
    nop

    .line 648
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 637
    nop

    .line 636
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v14

    .line 524
    nop

    .line 651
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 652
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 651
    nop

    .line 653
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v12, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 651
    nop

    .line 654
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 651
    nop

    .line 655
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 651
    nop

    .line 656
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 651
    nop

    .line 657
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 651
    nop

    .line 658
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v0, v10, v10, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 651
    nop

    .line 659
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 651
    nop

    .line 660
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 651
    nop

    .line 661
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 651
    nop

    .line 662
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 651
    nop

    .line 650
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v15

    .line 524
    nop

    .line 665
    new-array v4, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v10, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v6

    .line 666
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v8

    .line 665
    nop

    .line 667
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v12, v6, v11, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v10

    .line 665
    nop

    .line 668
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v6, v0, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v11

    .line 665
    nop

    .line 669
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v11, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v0

    .line 665
    nop

    .line 670
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v12

    .line 665
    nop

    .line 671
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v11, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v7

    .line 665
    nop

    .line 672
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v13

    .line 665
    nop

    .line 673
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v14, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v14

    .line 665
    nop

    .line 674
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v9, v12, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v15

    .line 665
    nop

    .line 675
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v6, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v9

    .line 665
    nop

    .line 676
    new-instance v5, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v5, v7, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v5, v4, v16

    .line 665
    nop

    .line 664
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    aput-object v4, v3, v9

    .line 524
    nop

    .line 679
    new-array v2, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v6, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v6

    .line 680
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v10, v6, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v8

    .line 679
    nop

    .line 681
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v7, v6, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v10

    .line 679
    nop

    .line 682
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v14, v6, v10, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v11

    .line 679
    nop

    .line 683
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v9, v6, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v0

    .line 679
    nop

    .line 684
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v6, v10, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v12

    .line 679
    nop

    .line 685
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v6, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v7

    .line 679
    nop

    .line 686
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v14, v0, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v13

    .line 679
    nop

    .line 687
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v9, v11, v10, v11}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v14

    .line 679
    nop

    .line 688
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v14, v7, v0, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v2, v15

    .line 679
    nop

    .line 689
    new-instance v0, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v0, v6, v7, v10, v10}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v0, v2, v9

    .line 679
    nop

    .line 690
    new-instance v0, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v0, v10, v10, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v0, v2, v16

    .line 679
    nop

    .line 678
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    aput-object v0, v3, v16

    .line 524
    nop

    .line 523
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    aput-object v0, v1, v11

    .line 13
    nop

    .line 12
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/ui/wall/BlockReflowsKt;->BLOCK_REFLOWS:Ljava/util/List;

    return-void
.end method

.method public static final getBLOCK_REFLOWS()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;>;>;"
        }
    .end annotation

    .line 12
    sget-object v0, Lcom/multitrack/app/player/ui/wall/BlockReflowsKt;->BLOCK_REFLOWS:Ljava/util/List;

    return-object v0
.end method
