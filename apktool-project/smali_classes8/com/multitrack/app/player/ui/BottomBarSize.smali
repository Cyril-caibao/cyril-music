.class public final Lcom/multitrack/app/player/ui/BottomBarSize;
.super Ljava/lang/Object;
.source "Common.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCommon.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Common.kt\ncom/multitrack/app/player/ui/BottomBarSize\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,154:1\n81#2:155\n107#2,2:156\n154#3:158\n154#3:159\n154#3:160\n*S KotlinDebug\n*F\n+ 1 Common.kt\ncom/multitrack/app/player/ui/BottomBarSize\n*L\n47#1:155\n47#1:156,2\n50#1:158\n53#1:159\n47#1:160\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0004\u00f8\u0001\u0000\u00a2\u0006\u0004\u0008\u0011\u0010\u000bR\u0017\u0010\u0003\u001a\u00020\u00048F\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0006\u001a\u0004\u0008\u0005\u0010\u0006R1\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00048F@BX\u0086\u008e\u0002\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0012\n\u0004\u0008\u000c\u0010\r\u001a\u0004\u0008\t\u0010\u0006\"\u0004\u0008\n\u0010\u000b\u0082\u0002\u000b\n\u0005\u0008\u00a1\u001e0\u0001\n\u0002\u0008!\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/BottomBarSize;",
        "",
        "()V",
        "inset",
        "Landroidx/compose/ui/unit/Dp;",
        "getInset-D9Ej5fM",
        "()F",
        "<set-?>",
        "measured",
        "getMeasured-D9Ej5fM",
        "setMeasured-0680j_4",
        "(F)V",
        "measured$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "report",
        "",
        "h",
        "report-0680j_4",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Lcom/multitrack/app/player/ui/BottomBarSize;

.field private static final measured$delegate:Landroidx/compose/runtime/MutableState;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/multitrack/app/player/ui/BottomBarSize;

    invoke-direct {v0}, Lcom/multitrack/app/player/ui/BottomBarSize;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/ui/BottomBarSize;->INSTANCE:Lcom/multitrack/app/player/ui/BottomBarSize;

    const/4 v0, 0x0

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->box-impl(F)Landroidx/compose/ui/unit/Dp;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/ui/BottomBarSize;->measured$delegate:Landroidx/compose/runtime/MutableState;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final setMeasured-0680j_4(F)V
    .locals 4

    sget-object v0, Lcom/multitrack/app/player/ui/BottomBarSize;->measured$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->box-impl(F)Landroidx/compose/ui/unit/Dp;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    nop

    return-void
.end method


# virtual methods
.method public final getInset-D9Ej5fM()F
    .locals 4

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/BottomBarSize;->getMeasured-D9Ej5fM()F

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-static {v0, v1}, Landroidx/compose/ui/unit/Dp;->compareTo-0680j_4(FF)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/BottomBarSize;->getMeasured-D9Ej5fM()F

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x50

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    move v0, v2

    :goto_0
    return v0
.end method

.method public final getMeasured-D9Ej5fM()F
    .locals 3

    sget-object v0, Lcom/multitrack/app/player/ui/BottomBarSize;->measured$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/unit/Dp;

    invoke-virtual {v0}, Landroidx/compose/ui/unit/Dp;->unbox-impl()F

    move-result v0

    return v0
.end method

.method public final report-0680j_4(F)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    invoke-static {p1, v0}, Landroidx/compose/ui/unit/Dp;->compareTo-0680j_4(FF)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/multitrack/app/player/ui/BottomBarSize;->getMeasured-D9Ej5fM()F

    move-result v0

    invoke-static {p1, v0}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/multitrack/app/player/ui/BottomBarSize;->setMeasured-0680j_4(F)V

    :cond_0
    return-void
.end method
