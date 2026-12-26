.class public final Lcom/multitrack/app/ui/UiDimens;
.super Ljava/lang/Object;
.source "UiDimens.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUiDimens.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UiDimens.kt\ncom/multitrack/app/ui/UiDimens\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,13:1\n154#2:14\n154#2:15\n154#2:16\n154#2:17\n154#2:18\n*S KotlinDebug\n*F\n+ 1 UiDimens.kt\ncom/multitrack/app/ui/UiDimens\n*L\n7#1:14\n8#1:15\n9#1:16\n10#1:17\n11#1:18\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u0019\u0010\u0003\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u0005\u0010\u0006R\u0019\u0010\u0008\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\t\u0010\u0006R\u0019\u0010\n\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u000b\u0010\u0006R\u0019\u0010\u000c\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\r\u0010\u0006R\u0019\u0010\u000e\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u000f\u0010\u0006\u0082\u0002\u000b\n\u0005\u0008\u00a1\u001e0\u0001\n\u0002\u0008!\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/multitrack/app/ui/UiDimens;",
        "",
        "()V",
        "HEADER_W",
        "Landroidx/compose/ui/unit/Dp;",
        "getHEADER_W-D9Ej5fM",
        "()F",
        "F",
        "LANE_H",
        "getLANE_H-D9Ej5fM",
        "NAV_H",
        "getNAV_H-D9Ej5fM",
        "RULER_H",
        "getRULER_H-D9Ej5fM",
        "TOOLBAR_H",
        "getTOOLBAR_H-D9Ej5fM",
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

.field private static final HEADER_W:F

.field public static final INSTANCE:Lcom/multitrack/app/ui/UiDimens;

.field private static final LANE_H:F

.field private static final NAV_H:F

.field private static final RULER_H:F

.field private static final TOOLBAR_H:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/multitrack/app/ui/UiDimens;

    invoke-direct {v0}, Lcom/multitrack/app/ui/UiDimens;-><init>()V

    sput-object v0, Lcom/multitrack/app/ui/UiDimens;->INSTANCE:Lcom/multitrack/app/ui/UiDimens;

    const/16 v0, 0xac

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    sput v0, Lcom/multitrack/app/ui/UiDimens;->HEADER_W:F

    const/16 v0, 0x28

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    sput v0, Lcom/multitrack/app/ui/UiDimens;->NAV_H:F

    const/16 v0, 0x1e

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    sput v0, Lcom/multitrack/app/ui/UiDimens;->RULER_H:F

    const/16 v0, 0x60

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    sput v0, Lcom/multitrack/app/ui/UiDimens;->LANE_H:F

    const/16 v0, 0x60

    const/4 v1, 0x0

    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    sput v0, Lcom/multitrack/app/ui/UiDimens;->TOOLBAR_H:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getHEADER_W-D9Ej5fM()F
    .locals 1

    sget v0, Lcom/multitrack/app/ui/UiDimens;->HEADER_W:F

    return v0
.end method

.method public final getLANE_H-D9Ej5fM()F
    .locals 1

    sget v0, Lcom/multitrack/app/ui/UiDimens;->LANE_H:F

    return v0
.end method

.method public final getNAV_H-D9Ej5fM()F
    .locals 1

    sget v0, Lcom/multitrack/app/ui/UiDimens;->NAV_H:F

    return v0
.end method

.method public final getRULER_H-D9Ej5fM()F
    .locals 1

    sget v0, Lcom/multitrack/app/ui/UiDimens;->RULER_H:F

    return v0
.end method

.method public final getTOOLBAR_H-D9Ej5fM()F
    .locals 1

    sget v0, Lcom/multitrack/app/ui/UiDimens;->TOOLBAR_H:F

    return v0
.end method
