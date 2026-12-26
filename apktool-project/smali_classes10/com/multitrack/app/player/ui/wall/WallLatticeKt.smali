.class public final Lcom/multitrack/app/player/ui/wall/WallLatticeKt;
.super Ljava/lang/Object;
.source "WallLattice.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWallLattice.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WallLattice.kt\ncom/multitrack/app/player/ui/wall/WallLatticeKt\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,431:1\n12313#2,2:432\n1360#3:434\n1446#3,2:435\n1549#3:437\n1620#3,3:438\n1448#3,3:441\n1360#3:444\n1446#3,2:445\n1549#3:447\n1620#3,3:448\n1448#3,3:451\n*S KotlinDebug\n*F\n+ 1 WallLattice.kt\ncom/multitrack/app/player/ui/wall/WallLatticeKt\n*L\n425#1:432,2\n109#1:434\n109#1:435,2\n109#1:437\n109#1:438,3\n109#1:441,3\n112#1:444\n112#1:445,2\n112#1:447\n112#1:448,3\n112#1:451,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000d\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u001a\u0014\u0010\u0010\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\tH\u0000\u001a\u0018\u0010\u0011\u001a\u00020\u00012\u0006\u0010\u0012\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u0001H\u0002\u001a(\u0010\u0014\u001a\n\u0012\u0004\u0012\u00020\n\u0018\u00010\t2\u0006\u0010\u0012\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u00012\u0006\u0010\u0015\u001a\u00020\u0001H\u0000\u001a\u001e\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u0012\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u0001H\u0000\u001a8\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00012\u0006\u0010\u001c\u001a\u00020\u00012\u0006\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020 H\u0002\u001a,\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u00062\u0006\u0010&\u001a\u00020\u0006H\u0000\u001a&\u0010\'\u001a\u00020(2\u000c\u0010)\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010*\u001a\u00020\u00012\u0006\u0010+\u001a\u00020\u0001H\u0000\u001a\u0010\u0010,\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a2\u0010-\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00012\u0006\u0010.\u001a\u00020\u00012\u0006\u0010/\u001a\u00020$2\u0006\u0010\u001f\u001a\u00020 H\u0000\u001aL\u00100\u001a\u0004\u0018\u00010\u00182\u0018\u00101\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020$0\"0\t2\u0006\u00102\u001a\u00020\u00062\u0006\u00103\u001a\u00020\u00062\u0006\u00104\u001a\u00020\u00062\u0006\u00105\u001a\u00020\u00062\u0006\u00106\u001a\u00020\u0006H\u0000\u001a\u0010\u00107\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a\u0018\u00108\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a4\u00109\u001a\u000e\u0012\u0004\u0012\u00020;\u0012\u0004\u0012\u00020$0:2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00012\u0006\u0010<\u001a\u00020\u00182\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a6\u0010=\u001a\u0008\u0012\u0004\u0012\u00020\u00180\t2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00012\u0006\u0010>\u001a\u00020?2\u0006\u0010@\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a>\u0010=\u001a\u0008\u0012\u0004\u0012\u00020\u00180\t2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00012\u0006\u0010>\u001a\u00020?2\u0006\u0010A\u001a\u00020\u00062\u0006\u0010B\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a:\u0010C\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00012\u0006\u0010.\u001a\u00020\u00012\u0006\u0010D\u001a\u00020\u00062\u0006\u0010E\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a\u0018\u0010F\u001a\u00020\u00012\u0006\u0010\u0012\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u0001H\u0002\u001a\u001a\u0010G\u001a\u0014\u0012\u0010\u0012\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\t0\tH\u0000\u001a\u0010\u0010H\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a\u0010\u0010I\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a(\u0010J\u001a\u00020?2\u0006\u00105\u001a\u00020\u00062\u0006\u00106\u001a\u00020\u00062\u0006\u0010%\u001a\u00020\u00062\u0006\u0010&\u001a\u00020\u0006H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\" \u0010\u0008\u001a\u0014\u0012\u0010\u0012\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\t0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u001a\u0010\u000b\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\" \u0010\u000c\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\r0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u000e\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u001a\u0010\u000f\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006K"
    }
    d2 = {
        "BLOCK_COLS",
        "",
        "BLOCK_ROWS",
        "EXPANSION_COLS",
        "EXPANSION_ROWS",
        "FIELD_ASPECT",
        "",
        "MAX_RENDERED_INSTANCES",
        "ORIENTED_REFLOWS",
        "",
        "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
        "ORIENTED_TEMPLATES",
        "REFLECTIONS",
        "Lkotlin/Function1;",
        "SLOTS_PER_BLOCK",
        "TEMPLATES",
        "baseTemplates",
        "blockOrientation",
        "blockColumn",
        "blockRow",
        "blockReflow",
        "expandedSlot",
        "blockTemplate",
        "buildInstance",
        "Lcom/multitrack/app/player/ui/wall/WallInstance;",
        "geometry",
        "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
        "totalEntries",
        "column",
        "row",
        "slotIndex",
        "metrics",
        "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
        "cameraToCenter",
        "Lkotlin/Pair;",
        "rect",
        "Lcom/multitrack/app/player/ui/wall/WallRect;",
        "viewportW",
        "viewportH",
        "coversExactly",
        "",
        "slots",
        "cols",
        "rows",
        "expandedSize",
        "followInstance",
        "queueIndex",
        "from",
        "hitInstance",
        "targets",
        "touchX",
        "touchY",
        "density",
        "cameraX",
        "cameraY",
        "keepFor",
        "latticeGeometry",
        "layoutExpandedBlock",
        "",
        "",
        "active",
        "layoutLattice",
        "bounds",
        "Lcom/multitrack/app/player/ui/wall/WallBounds;",
        "overscan",
        "overscanX",
        "overscanY",
        "locateNearestInstance",
        "pointX",
        "pointY",
        "mixBlockCoords",
        "orientedReflows",
        "overscanFor",
        "refineStepFor",
        "worldBounds",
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
.field public static final BLOCK_COLS:I = 0xc

.field public static final BLOCK_ROWS:I = 0x8

.field public static final EXPANSION_COLS:I = 0x6

.field public static final EXPANSION_ROWS:I = 0x6

.field private static final FIELD_ASPECT:F = 2.2f

.field public static final MAX_RENDERED_INSTANCES:I = 0x190

.field private static final ORIENTED_REFLOWS:Ljava/util/List;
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

.field private static final ORIENTED_TEMPLATES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final REFLECTIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final SLOTS_PER_BLOCK:I = 0xc

.field private static final TEMPLATES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 36

    .line 73
    nop

    .line 74
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/util/List;

    .line 75
    const/16 v2, 0xc

    new-array v3, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x2

    invoke-direct {v4, v5, v5, v6, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v5

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    const/4 v8, 0x6

    invoke-direct {v4, v6, v5, v8, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/4 v9, 0x1

    aput-object v4, v3, v9

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    const/16 v10, 0x9

    invoke-direct {v4, v10, v5, v6, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v7

    .line 76
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v5, v7, v6, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v6

    .line 75
    nop

    .line 76
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v10, v7, v6, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v0

    .line 75
    nop

    .line 76
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v5, v0, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/4 v11, 0x5

    aput-object v4, v3, v11

    .line 75
    nop

    .line 77
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v0, v0, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v8

    .line 75
    nop

    .line 77
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v8, v0, v6, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/4 v12, 0x7

    aput-object v4, v3, v12

    .line 75
    nop

    .line 77
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v0, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/16 v13, 0x8

    aput-object v4, v3, v13

    .line 75
    nop

    .line 78
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v8, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v10

    .line 75
    nop

    .line 78
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v13, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/16 v14, 0xa

    aput-object v4, v3, v14

    .line 75
    nop

    .line 78
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v14, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    const/16 v15, 0xb

    aput-object v4, v3, v15

    .line 75
    nop

    .line 74
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    aput-object v3, v1, v5

    .line 81
    new-array v3, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v5, v5, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v5

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v7, v5, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v9

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v0, v5, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v7

    .line 82
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v8, v5, v8, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v6

    .line 81
    nop

    .line 82
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v5, v6, v8, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v0

    .line 81
    nop

    .line 82
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v8, v0, v7, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v11

    .line 81
    nop

    .line 83
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v13, v0, v7, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v8

    .line 81
    nop

    .line 83
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v14, v0, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v12

    .line 81
    nop

    .line 83
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v5, v11, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v13

    .line 81
    nop

    .line 84
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v7, v11, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v10

    .line 81
    nop

    .line 84
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v0, v11, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v14

    .line 81
    nop

    .line 84
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v14, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v15

    .line 81
    nop

    .line 80
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    aput-object v3, v1, v9

    .line 74
    nop

    .line 87
    new-array v3, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v5, v5, v8, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v5

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v8, v5, v8, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v9

    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v8, v6, v0, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v7

    .line 88
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v14, v6, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v6

    .line 87
    nop

    .line 88
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v5, v0, v0, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v0

    .line 87
    nop

    .line 88
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v0, v0, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v11

    .line 87
    nop

    .line 89
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v14, v11, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v8

    .line 87
    nop

    .line 89
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v5, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v12

    .line 87
    nop

    .line 89
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v7, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v13

    .line 87
    nop

    .line 90
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v0, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v10

    .line 87
    nop

    .line 90
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v8, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v14

    .line 87
    nop

    .line 90
    new-instance v4, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v4, v13, v8, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v4, v3, v15

    .line 87
    nop

    .line 86
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    aput-object v3, v1, v7

    .line 74
    nop

    .line 93
    new-array v2, v2, [Lcom/multitrack/app/player/ui/wall/BlockSlot;

    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v5, v5, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v5

    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v7, v5, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v9

    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v0, v5, v0, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v7

    .line 94
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v13, v5, v7, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v6

    .line 93
    nop

    .line 94
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v14, v5, v7, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v0

    .line 93
    nop

    .line 94
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v5, v7, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v11

    .line 93
    nop

    .line 95
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v7, v7, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v8

    .line 93
    nop

    .line 95
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v0, v6, v0, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v12

    .line 93
    nop

    .line 95
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v7, v0, v7, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v13

    .line 93
    nop

    .line 96
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v13, v0, v0, v0}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v10

    .line 93
    nop

    .line 96
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v5, v11, v7, v6}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v14

    .line 93
    nop

    .line 96
    new-instance v3, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-direct {v3, v7, v8, v8, v7}, Lcom/multitrack/app/player/ui/wall/BlockSlot;-><init>(IIII)V

    aput-object v3, v2, v15

    .line 93
    nop

    .line 92
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    aput-object v2, v1, v6

    .line 74
    nop

    .line 73
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->TEMPLATES:Ljava/util/List;

    .line 101
    nop

    .line 102
    new-array v0, v0, [Lkotlin/jvm/functions/Function1;

    .line 101
    sget-object v1, Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$1;->INSTANCE:Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$1;

    aput-object v1, v0, v5

    .line 102
    nop

    .line 101
    sget-object v1, Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$2;->INSTANCE:Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$2;

    aput-object v1, v0, v9

    .line 102
    nop

    .line 101
    sget-object v1, Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$3;->INSTANCE:Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$3;

    aput-object v1, v0, v7

    .line 102
    nop

    .line 101
    sget-object v1, Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;->INSTANCE:Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;

    aput-object v1, v0, v6

    .line 102
    nop

    .line 101
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->REFLECTIONS:Ljava/util/List;

    .line 109
    sget-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->TEMPLATES:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 434
    .local v1, "$i$f$flatMap":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 435
    .local v4, "$i$f$flatMapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 436
    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/util/List;

    .local v7, "t":Ljava/util/List;
    const/4 v8, 0x0

    .line 109
    .local v8, "$i$a$-flatMap-WallLatticeKt$ORIENTED_TEMPLATES$1":I
    sget-object v9, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->REFLECTIONS:Ljava/util/List;

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 437
    .local v10, "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    invoke-static {v9, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v9

    .local v12, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 438
    .local v13, "$i$f$mapTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 439
    .local v16, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v14, v16

    check-cast v14, Lkotlin/jvm/functions/Function1;

    .local v14, "r":Lkotlin/jvm/functions/Function1;
    const/16 v18, 0x0

    .line 109
    .local v18, "$i$a$-map-WallLatticeKt$ORIENTED_TEMPLATES$1$1":I
    move-object/from16 v19, v0

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v19, "$this$flatMap$iv":Ljava/lang/Iterable;
    move-object v0, v7

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 437
    .local v20, "$i$f$map":I
    move/from16 v21, v1

    .end local v1    # "$i$f$flatMap":I
    .local v21, "$i$f$flatMap":I
    new-instance v1, Ljava/util/ArrayList;

    move-object/from16 v22, v3

    move/from16 v23, v4

    const/16 v3, 0xa

    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMapTo":I
    .local v22, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .local v23, "$i$f$flatMapTo":I
    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 438
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_2
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v25

    if-eqz v25, :cond_0

    move-object/from16 v25, v0

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .local v25, "$this$map$iv":Ljava/lang/Iterable;
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 439
    .local v0, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v26, v3

    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v26, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    invoke-interface {v14, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v25

    move-object/from16 v3, v26

    goto :goto_2

    .line 440
    .end local v25    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v26    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    .restart local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :cond_0
    move-object/from16 v25, v0

    move-object/from16 v26, v3

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    .restart local v25    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v0, v1

    check-cast v0, Ljava/util/List;

    .line 437
    nop

    .line 109
    .end local v20    # "$i$f$map":I
    .end local v25    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 439
    .end local v14    # "r":Lkotlin/jvm/functions/Function1;
    .end local v18    # "$i$a$-map-WallLatticeKt$ORIENTED_TEMPLATES$1$1":I
    invoke-interface {v11, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v19

    move/from16 v1, v21

    move-object/from16 v3, v22

    move/from16 v4, v23

    const/16 v14, 0xa

    goto :goto_1

    .line 440
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    .end local v19    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$flatMap":I
    .end local v22    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$flatMapTo":I
    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$flatMap":I
    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .local v4, "$i$f$flatMapTo":I
    :cond_1
    move-object/from16 v19, v0

    move/from16 v21, v1

    move-object/from16 v22, v3

    move/from16 v23, v4

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$flatMap":I
    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMapTo":I
    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapTo":I
    .restart local v19    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v21    # "$i$f$flatMap":I
    .restart local v22    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v23    # "$i$f$flatMapTo":I
    move-object v0, v11

    check-cast v0, Ljava/util/List;

    .line 437
    nop

    .line 109
    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$map":I
    nop

    .line 436
    .end local v7    # "t":Ljava/util/List;
    .end local v8    # "$i$a$-flatMap-WallLatticeKt$ORIENTED_TEMPLATES$1":I
    check-cast v0, Ljava/lang/Iterable;

    .line 441
    .local v0, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v0, v19

    const/16 v14, 0xa

    goto/16 :goto_0

    .line 443
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .end local v19    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$flatMap":I
    .end local v22    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$flatMapTo":I
    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$flatMap":I
    .restart local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$flatMapTo":I
    :cond_2
    move-object/from16 v19, v0

    move/from16 v21, v1

    move-object/from16 v22, v3

    move/from16 v23, v4

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$flatMap":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMapTo":I
    .restart local v19    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v21    # "$i$f$flatMap":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 434
    nop

    .line 109
    .end local v19    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$flatMap":I
    sput-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->ORIENTED_TEMPLATES:Ljava/util/List;

    .line 112
    invoke-static {}, Lcom/multitrack/app/player/ui/wall/BlockReflowsKt;->getBLOCK_REFLOWS()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .restart local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 444
    .restart local v1    # "$i$f$flatMap":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .restart local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 445
    .restart local v4    # "$i$f$flatMapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 446
    .restart local v6    # "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/util/List;

    .local v7, "perSlot":Ljava/util/List;
    const/4 v8, 0x0

    .line 112
    .local v8, "$i$a$-flatMap-WallLatticeKt$ORIENTED_REFLOWS$1":I
    sget-object v9, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->REFLECTIONS:Ljava/util/List;

    check-cast v9, Ljava/lang/Iterable;

    .restart local v9    # "$this$map$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 447
    .restart local v10    # "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v9, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v11, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .restart local v11    # "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v9

    .restart local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 448
    .restart local v13    # "$i$f$mapTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 449
    .local v15, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v0

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v16, "$this$flatMap$iv":Ljava/lang/Iterable;
    move-object v0, v15

    check-cast v0, Lkotlin/jvm/functions/Function1;

    .local v0, "r":Lkotlin/jvm/functions/Function1;
    const/16 v18, 0x0

    .line 112
    .local v18, "$i$a$-map-WallLatticeKt$ORIENTED_REFLOWS$1$1":I
    move/from16 v19, v1

    .end local v1    # "$i$f$flatMap":I
    .local v19, "$i$f$flatMap":I
    move-object v1, v7

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 447
    .restart local v20    # "$i$f$map":I
    move-object/from16 v21, v3

    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .local v21, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    new-instance v3, Ljava/util/ArrayList;

    move/from16 v22, v4

    move-object/from16 v23, v5

    const/16 v4, 0xa

    .end local v4    # "$i$f$flatMapTo":I
    .local v22, "$i$f$flatMapTo":I
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 448
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_5
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v25

    if-eqz v25, :cond_4

    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v25

    .line 449
    .local v25, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v26, v25

    check-cast v26, Ljava/util/List;

    .local v26, "slots":Ljava/util/List;
    const/16 v27, 0x0

    .line 112
    .local v27, "$i$a$-map-WallLatticeKt$ORIENTED_REFLOWS$1$1$1":I
    move-object/from16 v28, v1

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .local v28, "$this$map$iv":Ljava/lang/Iterable;
    move-object/from16 v1, v26

    check-cast v1, Ljava/lang/Iterable;

    .restart local v1    # "$this$map$iv":Ljava/lang/Iterable;
    const/16 v29, 0x0

    .line 447
    .local v29, "$i$f$map":I
    move-object/from16 v30, v4

    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v30, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    new-instance v4, Ljava/util/ArrayList;

    move/from16 v31, v5

    move-object/from16 v17, v6

    const/16 v5, 0xa

    .end local v5    # "$i$f$mapTo":I
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .local v17, "element$iv$iv":Ljava/lang/Object;
    .local v31, "$i$f$mapTo":I
    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v1

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v32, 0x0

    .line 448
    .local v32, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v33

    :goto_6
    invoke-interface/range {v33 .. v33}, Ljava/util/Iterator;->hasNext()Z

    move-result v34

    if-eqz v34, :cond_3

    invoke-interface/range {v33 .. v33}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 449
    .local v5, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v35, v1

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .local v35, "$this$map$iv":Ljava/lang/Iterable;
    invoke-interface {v0, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v35

    const/16 v5, 0xa

    goto :goto_6

    .line 450
    .end local v5    # "item$iv$iv":Ljava/lang/Object;
    .end local v35    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v1    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_3
    move-object/from16 v35, v1

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v32    # "$i$f$mapTo":I
    .restart local v35    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 447
    nop

    .line 112
    .end local v29    # "$i$f$map":I
    .end local v35    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 449
    .end local v26    # "slots":Ljava/util/List;
    .end local v27    # "$i$a$-map-WallLatticeKt$ORIENTED_REFLOWS$1$1$1":I
    invoke-interface {v3, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v6, v17

    move-object/from16 v1, v28

    move-object/from16 v4, v30

    move/from16 v5, v31

    goto :goto_5

    .line 450
    .end local v17    # "element$iv$iv":Ljava/lang/Object;
    .end local v25    # "item$iv$iv":Ljava/lang/Object;
    .end local v28    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v30    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v31    # "$i$f$mapTo":I
    .restart local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v5, "$i$f$mapTo":I
    .local v6, "element$iv$iv":Ljava/lang/Object;
    :cond_4
    move-object/from16 v28, v1

    move-object/from16 v30, v4

    move/from16 v31, v5

    move-object/from16 v17, v6

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .restart local v17    # "element$iv$iv":Ljava/lang/Object;
    .restart local v28    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v3

    check-cast v1, Ljava/util/List;

    .line 447
    nop

    .line 112
    .end local v20    # "$i$f$map":I
    .end local v28    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 449
    .end local v0    # "r":Lkotlin/jvm/functions/Function1;
    .end local v18    # "$i$a$-map-WallLatticeKt$ORIENTED_REFLOWS$1$1":I
    invoke-interface {v11, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v16

    move/from16 v1, v19

    move-object/from16 v3, v21

    move/from16 v4, v22

    move-object/from16 v5, v23

    goto/16 :goto_4

    .line 450
    .end local v15    # "item$iv$iv":Ljava/lang/Object;
    .end local v16    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v17    # "element$iv$iv":Ljava/lang/Object;
    .end local v19    # "$i$f$flatMap":I
    .end local v21    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$flatMapTo":I
    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$flatMap":I
    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .local v4, "$i$f$flatMapTo":I
    .restart local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_5
    move-object/from16 v16, v0

    move/from16 v19, v1

    move-object/from16 v21, v3

    move/from16 v22, v4

    move-object/from16 v23, v5

    move-object/from16 v17, v6

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$flatMap":I
    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMapTo":I
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapTo":I
    .restart local v16    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v17    # "element$iv$iv":Ljava/lang/Object;
    .restart local v19    # "$i$f$flatMap":I
    .restart local v21    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v22    # "$i$f$flatMapTo":I
    move-object v0, v11

    check-cast v0, Ljava/util/List;

    .line 447
    nop

    .line 112
    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$map":I
    nop

    .line 446
    .end local v7    # "perSlot":Ljava/util/List;
    .end local v8    # "$i$a$-flatMap-WallLatticeKt$ORIENTED_REFLOWS$1":I
    check-cast v0, Ljava/lang/Iterable;

    .line 451
    .local v0, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v0, v16

    goto/16 :goto_3

    .line 453
    .end local v16    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v17    # "element$iv$iv":Ljava/lang/Object;
    .end local v19    # "$i$f$flatMap":I
    .end local v21    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$flatMapTo":I
    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$flatMap":I
    .restart local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$flatMapTo":I
    :cond_6
    move-object/from16 v16, v0

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMapTo":I
    .restart local v16    # "$this$flatMap$iv":Ljava/lang/Iterable;
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 444
    nop

    .line 112
    .end local v1    # "$i$f$flatMap":I
    .end local v16    # "$this$flatMap$iv":Ljava/lang/Iterable;
    sput-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->ORIENTED_REFLOWS:Ljava/util/List;

    return-void
.end method

.method public static final baseTemplates()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;>;"
        }
    .end annotation

    .line 429
    sget-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->TEMPLATES:Ljava/util/List;

    return-object v0
.end method

.method private static final blockOrientation(II)I
    .locals 5
    .param p0, "blockColumn"    # I
    .param p1, "blockRow"    # I

    .line 128
    sget-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->TEMPLATES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 129
    .local v0, "count":I
    mul-int/lit8 v1, p1, 0x2

    add-int/2addr v1, p0

    rem-int/2addr v1, v0

    add-int/2addr v1, v0

    rem-int/2addr v1, v0

    .line 130
    .local v1, "template":I
    sget-object v2, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->REFLECTIONS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    mul-int/2addr v2, v1

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->mixBlockCoords(II)I

    move-result v3

    sget-object v4, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->REFLECTIONS:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    and-int/2addr v3, v4

    add-int/2addr v2, v3

    return v2
.end method

.method public static final blockReflow(III)Ljava/util/List;
    .locals 2
    .param p0, "blockColumn"    # I
    .param p1, "blockRow"    # I
    .param p2, "expandedSlot"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;"
        }
    .end annotation

    .line 138
    if-ltz p2, :cond_1

    const/16 v0, 0xc

    if-lt p2, v0, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    sget-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->ORIENTED_REFLOWS:Ljava/util/List;

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->blockOrientation(II)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0

    .line 138
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static final blockTemplate(II)Ljava/util/List;
    .locals 2
    .param p0, "blockColumn"    # I
    .param p1, "blockRow"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;"
        }
    .end annotation

    .line 134
    sget-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->ORIENTED_TEMPLATES:Ljava/util/List;

    invoke-static {p0, p1}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->blockOrientation(II)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final buildInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IIIILcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;
    .locals 22
    .param p0, "geometry"    # Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .param p1, "totalEntries"    # I
    .param p2, "column"    # I
    .param p3, "row"    # I
    .param p4, "slotIndex"    # I
    .param p5, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;

    .line 181
    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p4

    int-to-float v3, v0

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlocksPerRow()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-float v3, v3

    float-to-int v3, v3

    .line 182
    .local v3, "repeatX":I
    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockRows()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-float v4, v4

    float-to-int v14, v4

    .line 183
    .local v14, "repeatY":I
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlocksPerRow()I

    move-result v4

    mul-int/2addr v4, v3

    sub-int v15, v0, v4

    .line 184
    .local v15, "localColumn":I
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockRows()I

    move-result v4

    mul-int/2addr v4, v14

    sub-int v13, v1, v4

    .line 185
    .local v13, "localRow":I
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlocksPerRow()I

    move-result v4

    mul-int/2addr v4, v13

    add-int/2addr v4, v15

    mul-int/lit8 v4, v4, 0xc

    add-int v12, v4, v2

    .line 186
    .local v12, "cellSlot":I
    invoke-static {v15, v13}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->blockTemplate(II)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    .line 187
    .local v16, "slot":Lcom/multitrack/app/player/ui/wall/BlockSlot;
    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getPitch()F

    move-result v17

    .line 188
    .local v17, "pitch":F
    new-instance v18, Lcom/multitrack/app/player/ui/wall/WallInstance;

    .line 189
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 191
    if-lez p1, :cond_0

    rem-int v4, v12, p1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    move v6, v4

    .line 192
    nop

    .line 193
    nop

    .line 194
    nop

    .line 195
    int-to-float v4, v3

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getCellWidth()F

    move-result v7

    mul-float/2addr v4, v7

    int-to-float v7, v15

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockWidth()F

    move-result v8

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    invoke-virtual/range {v16 .. v16}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getX()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v17

    add-float v10, v4, v7

    .line 196
    int-to-float v4, v14

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getCellHeight()F

    move-result v7

    mul-float/2addr v4, v7

    int-to-float v7, v13

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockHeight()F

    move-result v8

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    invoke-virtual/range {v16 .. v16}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getY()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v17

    add-float v11, v4, v7

    .line 197
    invoke-virtual/range {v16 .. v16}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getCols()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v17

    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getGap()F

    move-result v7

    sub-float v19, v4, v7

    .line 198
    invoke-virtual/range {v16 .. v16}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getRows()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v17

    invoke-virtual/range {p5 .. p5}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getGap()F

    move-result v7

    sub-float v20, v4, v7

    .line 188
    move-object/from16 v4, v18

    move v7, v12

    move v8, v3

    move v9, v14

    move/from16 v21, v12

    .end local v12    # "cellSlot":I
    .local v21, "cellSlot":I
    move/from16 v12, v19

    move/from16 v19, v13

    .end local v13    # "localRow":I
    .local v19, "localRow":I
    move/from16 v13, v20

    invoke-direct/range {v4 .. v13}, Lcom/multitrack/app/player/ui/wall/WallInstance;-><init>(Ljava/lang/String;IIIIFFFF)V

    return-object v18
.end method

.method public static final cameraToCenter(Lcom/multitrack/app/player/ui/wall/WallRect;FF)Lkotlin/Pair;
    .locals 5
    .param p0, "rect"    # Lcom/multitrack/app/player/ui/wall/WallRect;
    .param p1, "viewportW"    # F
    .param p2, "viewportH"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/WallRect;",
            "FF)",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const-string v0, "rect"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 381
    const/high16 v0, 0x40000000    # 2.0f

    div-float v1, p1, v0

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallRect;->getX()F

    move-result v2

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallRect;->getWidth()F

    move-result v3

    div-float/2addr v3, v0

    add-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    div-float v2, p2, v0

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallRect;->getY()F

    move-result v3

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallRect;->getHeight()F

    move-result v4

    div-float/2addr v4, v0

    add-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method public static final coversExactly(Ljava/util/List;II)Z
    .locals 11
    .param p0, "slots"    # Ljava/util/List;
    .param p1, "cols"    # I
    .param p2, "rows"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
            ">;II)Z"
        }
    .end annotation

    const-string v0, "slots"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 415
    mul-int v0, p1, p2

    new-array v0, v0, [I

    .line 416
    .local v0, "seen":[I
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    .line 417
    .local v2, "slot":Lcom/multitrack/app/player/ui/wall/BlockSlot;
    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getCols()I

    move-result v5

    if-lez v5, :cond_6

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getRows()I

    move-result v5

    if-gtz v5, :cond_1

    goto :goto_3

    .line 418
    :cond_1
    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getX()I

    move-result v5

    if-ltz v5, :cond_5

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getY()I

    move-result v5

    if-ltz v5, :cond_5

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getX()I

    move-result v5

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getCols()I

    move-result v6

    add-int/2addr v5, v6

    if-gt v5, p1, :cond_5

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getY()I

    move-result v5

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getRows()I

    move-result v6

    add-int/2addr v5, v6

    if-le v5, p2, :cond_2

    goto :goto_2

    .line 419
    :cond_2
    const/4 v5, 0x0

    .local v5, "dy":I
    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getRows()I

    move-result v6

    :goto_0
    if-ge v5, v6, :cond_0

    const/4 v7, 0x0

    .local v7, "dx":I
    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getCols()I

    move-result v8

    :goto_1
    if-ge v7, v8, :cond_4

    .line 420
    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getY()I

    move-result v9

    add-int/2addr v9, v5

    mul-int/2addr v9, p1

    invoke-virtual {v2}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getX()I

    move-result v10

    add-int/2addr v9, v10

    add-int/2addr v9, v7

    .line 421
    .local v9, "idx":I
    aget v10, v0, v9

    if-eqz v10, :cond_3

    return v3

    .line 422
    :cond_3
    aput v4, v0, v9

    .line 419
    .end local v9    # "idx":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .end local v7    # "dx":I
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 418
    .end local v5    # "dy":I
    :cond_5
    :goto_2
    return v3

    .line 417
    :cond_6
    :goto_3
    return v3

    .line 425
    .end local v2    # "slot":Lcom/multitrack/app/player/ui/wall/BlockSlot;
    :cond_7
    move-object v1, v0

    .local v1, "$this$all$iv":[I
    const/4 v2, 0x0

    .line 432
    .local v2, "$i$f$all":I
    array-length v5, v1

    move v6, v3

    :goto_4
    if-ge v6, v5, :cond_a

    aget v7, v1, v6

    .local v7, "element$iv":I
    move v8, v7

    .local v8, "it":I
    const/4 v9, 0x0

    .line 425
    .local v9, "$i$a$-all-WallLatticeKt$coversExactly$1":I
    if-ne v8, v4, :cond_8

    move v8, v4

    goto :goto_5

    :cond_8
    move v8, v3

    .line 432
    .end local v8    # "it":I
    .end local v9    # "$i$a$-all-WallLatticeKt$coversExactly$1":I
    :goto_5
    if-nez v8, :cond_9

    goto :goto_6

    .end local v7    # "element$iv":I
    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 433
    :cond_a
    move v3, v4

    .line 425
    .end local v1    # "$this$all$iv":[I
    .end local v2    # "$i$f$all":I
    :goto_6
    return v3
.end method

.method public static final expandedSize(Lcom/multitrack/app/player/ui/wall/WallMetrics;)F
    .locals 2
    .param p0, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;

    const-string v0, "metrics"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 373
    const/4 v0, 0x6

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getPitch()F

    move-result v1

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getGap()F

    move-result v1

    sub-float/2addr v0, v1

    return v0
.end method

.method public static final followInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IILcom/multitrack/app/player/ui/wall/WallRect;Lcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;
    .locals 9
    .param p0, "geometry"    # Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .param p1, "totalEntries"    # I
    .param p2, "queueIndex"    # I
    .param p3, "from"    # Lcom/multitrack/app/player/ui/wall/WallRect;
    .param p4, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;

    const-string v0, "geometry"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "from"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metrics"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 349
    nop

    .line 350
    nop

    .line 351
    nop

    .line 352
    invoke-virtual {p3}, Lcom/multitrack/app/player/ui/wall/WallRect;->getX()F

    move-result v0

    invoke-virtual {p3}, Lcom/multitrack/app/player/ui/wall/WallRect;->getWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float v6, v0, v1

    .line 353
    invoke-virtual {p3}, Lcom/multitrack/app/player/ui/wall/WallRect;->getY()F

    move-result v0

    invoke-virtual {p3}, Lcom/multitrack/app/player/ui/wall/WallRect;->getHeight()F

    move-result v1

    div-float/2addr v1, v2

    add-float v7, v0, v1

    .line 354
    nop

    .line 348
    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v8, p4

    invoke-static/range {v3 .. v8}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->locateNearestInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IIFFLcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v0

    .line 355
    return-object v0
.end method

.method public static final hitInstance(Ljava/util/List;FFFFF)Lcom/multitrack/app/player/ui/wall/WallInstance;
    .locals 8
    .param p0, "targets"    # Ljava/util/List;
    .param p1, "touchX"    # F
    .param p2, "touchY"    # F
    .param p3, "density"    # F
    .param p4, "cameraX"    # F
    .param p5, "cameraY"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lcom/multitrack/app/player/ui/wall/WallRect;",
            ">;>;FFFFF)",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;"
        }
    .end annotation

    const-string v0, "targets"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 401
    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 402
    :cond_0
    div-float v0, p1, p3

    sub-float/2addr v0, p4

    .line 403
    .local v0, "wx":F
    div-float v1, p2, p3

    sub-float/2addr v1, p5

    .line 404
    .local v1, "wy":F
    const/4 v2, 0x0

    .line 405
    .local v2, "hit":Lcom/multitrack/app/player/ui/wall/WallInstance;
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlin/Pair;

    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/multitrack/app/player/ui/wall/WallInstance;

    .local v5, "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/multitrack/app/player/ui/wall/WallRect;

    .line 406
    .local v4, "rect":Lcom/multitrack/app/player/ui/wall/WallRect;
    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/wall/WallRect;->getX()F

    move-result v6

    cmpl-float v6, v0, v6

    if-ltz v6, :cond_1

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/wall/WallRect;->getX()F

    move-result v6

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/wall/WallRect;->getWidth()F

    move-result v7

    add-float/2addr v6, v7

    cmpg-float v6, v0, v6

    if-gtz v6, :cond_1

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/wall/WallRect;->getY()F

    move-result v6

    cmpl-float v6, v1, v6

    if-ltz v6, :cond_1

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/wall/WallRect;->getY()F

    move-result v6

    invoke-virtual {v4}, Lcom/multitrack/app/player/ui/wall/WallRect;->getHeight()F

    move-result v7

    add-float/2addr v6, v7

    cmpg-float v6, v1, v6

    if-gtz v6, :cond_1

    .line 407
    move-object v2, v5

    .end local v4    # "rect":Lcom/multitrack/app/player/ui/wall/WallRect;
    .end local v5    # "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    goto :goto_0

    .line 410
    :cond_2
    return-object v2
.end method

.method public static final keepFor(Lcom/multitrack/app/player/ui/wall/WallMetrics;)F
    .locals 2
    .param p0, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;

    const-string v0, "metrics"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 367
    invoke-static {p0}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->overscanFor(Lcom/multitrack/app/player/ui/wall/WallMetrics;)F

    move-result v0

    const v1, 0x3fcccccd    # 1.6f

    mul-float/2addr v0, v1

    return v0
.end method

.method public static final latticeGeometry(ILcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .locals 17
    .param p0, "totalEntries"    # I
    .param p1, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;

    const-string v0, "metrics"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    invoke-virtual/range {p1 .. p1}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getPitch()F

    move-result v0

    .line 150
    .local v0, "pitch":F
    const/16 v2, 0xc

    int-to-float v3, v2

    mul-float v12, v3, v0

    .line 151
    .local v12, "blockWidth":F
    const/16 v4, 0x8

    int-to-float v4, v4

    mul-float v13, v4, v0

    .line 152
    .local v13, "blockHeight":F
    const/4 v5, 0x0

    move/from16 v14, p0

    invoke-static {v5, v14}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-float v3, v5

    float-to-int v3, v3

    const/4 v5, 0x1

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 153
    .local v3, "blocks":I
    if-gt v3, v5, :cond_0

    goto :goto_0

    .line 154
    :cond_0
    nop

    .line 155
    const v6, 0x400ccccd    # 2.2f

    int-to-float v7, v3

    mul-float/2addr v7, v6

    mul-float/2addr v7, v4

    const/high16 v4, 0x41400000    # 12.0f

    div-float/2addr v7, v4

    float-to-double v6, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v4, v6

    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 153
    :goto_0
    move v15, v5

    .line 157
    .local v15, "blocksPerRow":I
    int-to-float v4, v3

    int-to-float v5, v15

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-float v4, v4

    float-to-int v11, v4

    .line 158
    .local v11, "blockRows":I
    new-instance v16, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;

    .line 159
    nop

    .line 160
    nop

    .line 161
    mul-int v4, v15, v11

    mul-int/lit8 v7, v4, 0xc

    .line 162
    int-to-float v2, v15

    mul-float v8, v2, v12

    .line 163
    int-to-float v2, v11

    mul-float v9, v2, v13

    .line 164
    nop

    .line 165
    nop

    .line 158
    move-object/from16 v4, v16

    move v5, v15

    move v6, v11

    move v10, v12

    move v2, v11

    .end local v11    # "blockRows":I
    .local v2, "blockRows":I
    move v11, v13

    invoke-direct/range {v4 .. v11}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;-><init>(IIIFFFF)V

    return-object v16
.end method

.method public static final layoutExpandedBlock(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallInstance;Lcom/multitrack/app/player/ui/wall/WallMetrics;)Ljava/util/Map;
    .locals 20
    .param p0, "geometry"    # Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .param p1, "totalEntries"    # I
    .param p2, "active"    # Lcom/multitrack/app/player/ui/wall/WallInstance;
    .param p3, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
            "I",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/multitrack/app/player/ui/wall/WallRect;",
            ">;"
        }
    .end annotation

    const-string v0, "geometry"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "active"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metrics"

    move-object/from16 v3, p3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 308
    if-gtz p1, :cond_0

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 309
    :cond_0
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getCellSlot()I

    move-result v0

    const/16 v4, 0xc

    div-int/2addr v0, v4

    .line 310
    .local v0, "blockInCell":I
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlocksPerRow()I

    move-result v5

    rem-int v5, v0, v5

    .line 311
    .local v5, "localColumn":I
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlocksPerRow()I

    move-result v6

    div-int v6, v0, v6

    .line 312
    .local v6, "localRow":I
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getCellSlot()I

    move-result v7

    rem-int/2addr v7, v4

    .line 313
    .local v7, "expandedSlot":I
    invoke-static {v5, v6, v7}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->blockReflow(III)Ljava/util/List;

    move-result-object v8

    if-nez v8, :cond_1

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v4

    return-object v4

    .line 315
    .local v8, "reflow":Ljava/util/List;
    :cond_1
    invoke-virtual/range {p3 .. p3}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getPitch()F

    move-result v9

    .line 316
    .local v9, "pitch":F
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getRepeatX()I

    move-result v10

    int-to-float v10, v10

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getCellWidth()F

    move-result v11

    mul-float/2addr v10, v11

    int-to-float v11, v5

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockWidth()F

    move-result v12

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    .line 317
    .local v10, "originX":F
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getRepeatY()I

    move-result v11

    int-to-float v11, v11

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getCellHeight()F

    move-result v12

    mul-float/2addr v11, v12

    int-to-float v12, v6

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockHeight()F

    move-result v13

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    .line 319
    .local v11, "originY":F
    new-instance v12, Ljava/util/HashMap;

    const/16 v13, 0x18

    invoke-direct {v12, v13}, Ljava/util/HashMap;-><init>(I)V

    .line 320
    .local v12, "out":Ljava/util/HashMap;
    const/4 v13, 0x0

    .line 321
    .local v13, "slotIndex":I
    :goto_0
    if-ge v13, v4, :cond_2

    .line 322
    invoke-interface {v8, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    .line 323
    .local v14, "slot":Lcom/multitrack/app/player/ui/wall/BlockSlot;
    mul-int/lit8 v15, v0, 0xc

    add-int/2addr v15, v13

    .line 324
    .local v15, "cellSlot":I
    move-object v4, v12

    check-cast v4, Ljava/util/Map;

    move/from16 v16, v0

    .end local v0    # "blockInCell":I
    .local v16, "blockInCell":I
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getRepeatX()I

    move-result v0

    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getRepeatY()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/multitrack/app/player/ui/wall/WallRect;

    .line 325
    invoke-virtual {v14}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getX()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v9

    add-float/2addr v2, v10

    .line 326
    invoke-virtual {v14}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getY()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v9

    add-float/2addr v3, v11

    .line 327
    move/from16 v17, v5

    .end local v5    # "localColumn":I
    .local v17, "localColumn":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getCols()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v9

    invoke-virtual/range {p3 .. p3}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getGap()F

    move-result v18

    sub-float v5, v5, v18

    .line 328
    move/from16 v18, v6

    .end local v6    # "localRow":I
    .local v18, "localRow":I
    invoke-virtual {v14}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getRows()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v9

    invoke-virtual/range {p3 .. p3}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getGap()F

    move-result v19

    sub-float v6, v6, v19

    .line 324
    invoke-direct {v1, v2, v3, v5, v6}, Lcom/multitrack/app/player/ui/wall/WallRect;-><init>(FFFF)V

    invoke-interface {v4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    nop

    .end local v14    # "slot":Lcom/multitrack/app/player/ui/wall/BlockSlot;
    .end local v15    # "cellSlot":I
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v0, v16

    move/from16 v5, v17

    move/from16 v6, v18

    const/16 v4, 0xc

    goto :goto_0

    .line 332
    .end local v16    # "blockInCell":I
    .end local v17    # "localColumn":I
    .end local v18    # "localRow":I
    .restart local v0    # "blockInCell":I
    .restart local v5    # "localColumn":I
    .restart local v6    # "localRow":I
    :cond_2
    move/from16 v16, v0

    .end local v0    # "blockInCell":I
    .restart local v16    # "blockInCell":I
    move-object v0, v12

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method public static final layoutLattice(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallBounds;FFLcom/multitrack/app/player/ui/wall/WallMetrics;)Ljava/util/List;
    .locals 18
    .param p0, "geometry"    # Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .param p1, "totalEntries"    # I
    .param p2, "bounds"    # Lcom/multitrack/app/player/ui/wall/WallBounds;
    .param p3, "overscanX"    # F
    .param p4, "overscanY"    # F
    .param p5, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
            "I",
            "Lcom/multitrack/app/player/ui/wall/WallBounds;",
            "FF",
            "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
            ")",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;"
        }
    .end annotation

    const-string v0, "geometry"

    move-object/from16 v7, p0

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bounds"

    move-object/from16 v8, p2

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metrics"

    move-object/from16 v9, p5

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 215
    if-lez p1, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockHeight()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto/16 :goto_3

    .line 216
    :cond_0
    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallBounds;

    .line 217
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getLeft()F

    move-result v1

    sub-float v1, v1, p3

    .line 218
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getTop()F

    move-result v2

    sub-float v2, v2, p4

    .line 219
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getRight()F

    move-result v3

    add-float v3, v3, p3

    .line 220
    invoke-virtual/range {p2 .. p2}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getBottom()F

    move-result v4

    add-float v4, v4, p4

    .line 216
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/multitrack/app/player/ui/wall/WallBounds;-><init>(FFFF)V

    .line 222
    .local v0, "view":Lcom/multitrack/app/player/ui/wall/WallBounds;
    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getLeft()F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockWidth()F

    move-result v2

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v10, v1

    .line 223
    .local v10, "fromColumn":I
    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getRight()F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockWidth()F

    move-result v2

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v11, v1

    .line 224
    .local v11, "toColumn":I
    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getTop()F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockHeight()F

    move-result v2

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v12, v1

    .line 225
    .local v12, "fromRow":I
    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallBounds;->getBottom()F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockHeight()F

    move-result v2

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v13, v1

    .line 226
    .local v13, "toRow":I
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x40

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v14, v1

    .line 227
    .local v14, "out":Ljava/util/ArrayList;
    move v1, v12

    move v15, v1

    .line 228
    .local v15, "row":I
    :goto_0
    if-gt v15, v13, :cond_4

    .line 229
    move v1, v10

    move v6, v1

    .line 230
    .local v6, "column":I
    :goto_1
    if-gt v6, v11, :cond_3

    .line 231
    const/4 v1, 0x0

    move v5, v1

    .line 232
    .local v5, "slotIndex":I
    :goto_2
    const/16 v1, 0xc

    if-ge v5, v1, :cond_2

    .line 233
    move-object/from16 v1, p0

    move/from16 v2, p1

    move v3, v6

    move v4, v15

    move/from16 v16, v5

    .end local v5    # "slotIndex":I
    .local v16, "slotIndex":I
    move/from16 v17, v6

    .end local v6    # "column":I
    .local v17, "column":I
    move-object/from16 v6, p5

    invoke-static/range {v1 .. v6}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->buildInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IIIILcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v1

    .line 234
    .local v1, "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    invoke-virtual {v1}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getRect()Lcom/multitrack/app/player/ui/wall/WallRect;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/multitrack/app/player/ui/wall/WallBounds;->intersects(Lcom/multitrack/app/player/ui/wall/WallRect;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 235
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x190

    if-lt v2, v3, :cond_1

    move-object v2, v14

    check-cast v2, Ljava/util/List;

    return-object v2

    .line 238
    :cond_1
    nop

    .end local v1    # "instance":Lcom/multitrack/app/player/ui/wall/WallInstance;
    add-int/lit8 v5, v16, 0x1

    move/from16 v6, v17

    .end local v16    # "slotIndex":I
    .restart local v5    # "slotIndex":I
    goto :goto_2

    .line 240
    .end local v17    # "column":I
    .restart local v6    # "column":I
    :cond_2
    move/from16 v16, v5

    move/from16 v17, v6

    .end local v5    # "slotIndex":I
    .end local v6    # "column":I
    .restart local v17    # "column":I
    add-int/lit8 v6, v17, 0x1

    .end local v17    # "column":I
    .restart local v6    # "column":I
    goto :goto_1

    .line 242
    :cond_3
    move/from16 v17, v6

    .end local v6    # "column":I
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 244
    :cond_4
    move-object v1, v14

    check-cast v1, Ljava/util/List;

    return-object v1

    .line 215
    .end local v0    # "view":Lcom/multitrack/app/player/ui/wall/WallBounds;
    .end local v10    # "fromColumn":I
    .end local v11    # "toColumn":I
    .end local v12    # "fromRow":I
    .end local v13    # "toRow":I
    .end local v14    # "out":Ljava/util/ArrayList;
    .end local v15    # "row":I
    :cond_5
    :goto_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final layoutLattice(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallBounds;FLcom/multitrack/app/player/ui/wall/WallMetrics;)Ljava/util/List;
    .locals 6
    .param p0, "geometry"    # Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .param p1, "totalEntries"    # I
    .param p2, "bounds"    # Lcom/multitrack/app/player/ui/wall/WallBounds;
    .param p3, "overscan"    # F
    .param p4, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/ui/wall/LatticeGeometry;",
            "I",
            "Lcom/multitrack/app/player/ui/wall/WallBounds;",
            "F",
            "Lcom/multitrack/app/player/ui/wall/WallMetrics;",
            ")",
            "Ljava/util/List<",
            "Lcom/multitrack/app/player/ui/wall/WallInstance;",
            ">;"
        }
    .end annotation

    const-string v0, "geometry"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bounds"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metrics"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 254
    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->layoutLattice(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;ILcom/multitrack/app/player/ui/wall/WallBounds;FFLcom/multitrack/app/player/ui/wall/WallMetrics;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final locateNearestInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IIFFLcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;
    .locals 20
    .param p0, "geometry"    # Lcom/multitrack/app/player/ui/wall/LatticeGeometry;
    .param p1, "totalEntries"    # I
    .param p2, "queueIndex"    # I
    .param p3, "pointX"    # F
    .param p4, "pointY"    # F
    .param p5, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;

    move/from16 v6, p1

    move/from16 v7, p2

    const-string v0, "geometry"

    move-object/from16 v8, p0

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metrics"

    move-object/from16 v9, p5

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 268
    if-lez v6, :cond_3

    if-ltz v7, :cond_3

    if-lt v7, v6, :cond_0

    goto/16 :goto_1

    .line 269
    :cond_0
    const/4 v0, 0x0

    .line 270
    .local v0, "best":Lcom/multitrack/app/player/ui/wall/WallInstance;
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 271
    .local v1, "bestDistance":F
    move/from16 v2, p2

    move-object v10, v0

    move v11, v1

    move v12, v2

    .line 272
    .end local v0    # "best":Lcom/multitrack/app/player/ui/wall/WallInstance;
    .end local v1    # "bestDistance":F
    .local v10, "best":Lcom/multitrack/app/player/ui/wall/WallInstance;
    .local v11, "bestDistance":F
    .local v12, "cellSlot":I
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getCellSlots()I

    move-result v0

    if-ge v12, v0, :cond_2

    .line 273
    div-int/lit8 v13, v12, 0xc

    .line 274
    .local v13, "blockInCell":I
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlocksPerRow()I

    move-result v0

    rem-int v14, v13, v0

    .line 275
    .local v14, "localColumn":I
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlocksPerRow()I

    move-result v0

    div-int v15, v13, v0

    .line 276
    .local v15, "localRow":I
    rem-int/lit8 v16, v12, 0xc

    .line 277
    .local v16, "slotIndex":I
    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v14

    move v3, v15

    move/from16 v4, v16

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->buildInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IIIILcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v17

    .line 278
    .local v17, "base":Lcom/multitrack/app/player/ui/wall/WallInstance;
    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getX()F

    move-result v0

    sub-float v0, p3, v0

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getCellWidth()F

    move-result v1

    div-float/2addr v0, v1

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v18

    .line 279
    .local v18, "repeatX":I
    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getY()F

    move-result v0

    sub-float v0, p4, v0

    invoke-virtual/range {v17 .. v17}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getHeight()F

    move-result v1

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getCellHeight()F

    move-result v1

    div-float/2addr v0, v1

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v19

    .line 281
    .local v19, "repeatY":I
    nop

    .line 282
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlocksPerRow()I

    move-result v0

    mul-int v0, v0, v18

    add-int v2, v0, v14

    .line 283
    invoke-virtual/range {p0 .. p0}, Lcom/multitrack/app/player/ui/wall/LatticeGeometry;->getBlockRows()I

    move-result v0

    mul-int v0, v0, v19

    add-int v3, v0, v15

    .line 284
    nop

    .line 280
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->buildInstance(Lcom/multitrack/app/player/ui/wall/LatticeGeometry;IIIILcom/multitrack/app/player/ui/wall/WallMetrics;)Lcom/multitrack/app/player/ui/wall/WallInstance;

    move-result-object v0

    .line 286
    .local v0, "candidate":Lcom/multitrack/app/player/ui/wall/WallInstance;
    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getCenterX()F

    move-result v1

    sub-float v1, v1, p3

    .line 287
    .local v1, "dx":F
    invoke-virtual {v0}, Lcom/multitrack/app/player/ui/wall/WallInstance;->getCenterY()F

    move-result v2

    sub-float v2, v2, p4

    .line 288
    .local v2, "dy":F
    mul-float v3, v1, v1

    mul-float v4, v2, v2

    add-float/2addr v3, v4

    .line 289
    .local v3, "distance":F
    cmpg-float v4, v3, v11

    if-gez v4, :cond_1

    .line 290
    move v4, v3

    .line 291
    .end local v11    # "bestDistance":F
    .local v4, "bestDistance":F
    move-object v5, v0

    move v11, v4

    move-object v10, v5

    .line 293
    .end local v4    # "bestDistance":F
    .restart local v11    # "bestDistance":F
    :cond_1
    add-int/2addr v12, v6

    .end local v0    # "candidate":Lcom/multitrack/app/player/ui/wall/WallInstance;
    .end local v1    # "dx":F
    .end local v2    # "dy":F
    .end local v3    # "distance":F
    .end local v13    # "blockInCell":I
    .end local v14    # "localColumn":I
    .end local v15    # "localRow":I
    .end local v16    # "slotIndex":I
    .end local v17    # "base":Lcom/multitrack/app/player/ui/wall/WallInstance;
    .end local v18    # "repeatX":I
    .end local v19    # "repeatY":I
    goto/16 :goto_0

    .line 295
    :cond_2
    return-object v10

    .line 268
    .end local v10    # "best":Lcom/multitrack/app/player/ui/wall/WallInstance;
    .end local v11    # "bestDistance":F
    .end local v12    # "cellSlot":I
    :cond_3
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static final mixBlockCoords(II)I
    .locals 2
    .param p0, "blockColumn"    # I
    .param p1, "blockRow"    # I

    .line 116
    const v0, -0x61c88647

    mul-int/2addr v0, p0

    const v1, -0x7a143589

    mul-int/2addr v1, p1

    xor-int/2addr v0, v1

    .line 117
    .local v0, "v":I
    ushr-int/lit8 v1, v0, 0xf

    xor-int/2addr v0, v1

    .line 118
    const v1, 0x2c1b3c6d

    mul-int/2addr v0, v1

    .line 119
    ushr-int/lit8 v1, v0, 0xc

    xor-int/2addr v0, v1

    .line 120
    return v0
.end method

.method public static final orientedReflows()Ljava/util/List;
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

    .line 430
    sget-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt;->ORIENTED_REFLOWS:Ljava/util/List;

    return-object v0
.end method

.method public static final overscanFor(Lcom/multitrack/app/player/ui/wall/WallMetrics;)F
    .locals 2
    .param p0, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;

    const-string v0, "metrics"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 364
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getCellSize()F

    move-result v0

    const v1, 0x4079999a    # 3.9f

    mul-float/2addr v0, v1

    return v0
.end method

.method public static final refineStepFor(Lcom/multitrack/app/player/ui/wall/WallMetrics;)F
    .locals 2
    .param p0, "metrics"    # Lcom/multitrack/app/player/ui/wall/WallMetrics;

    const-string v0, "metrics"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 370
    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/wall/WallMetrics;->getCellSize()F

    move-result v0

    const v1, 0x3f99999a    # 1.2f

    mul-float/2addr v0, v1

    return v0
.end method

.method public static final worldBounds(FFFF)Lcom/multitrack/app/player/ui/wall/WallBounds;
    .locals 5
    .param p0, "cameraX"    # F
    .param p1, "cameraY"    # F
    .param p2, "viewportW"    # F
    .param p3, "viewportH"    # F

    .line 377
    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallBounds;

    neg-float v1, p0

    neg-float v2, p1

    sub-float v3, p2, p0

    sub-float v4, p3, p1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/multitrack/app/player/ui/wall/WallBounds;-><init>(FFFF)V

    return-object v0
.end method
