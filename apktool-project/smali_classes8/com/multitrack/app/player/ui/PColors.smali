.class public final Lcom/multitrack/app/player/ui/PColors;
.super Ljava/lang/Object;
.source "Common.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0014\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u0019\u0010\u0003\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u0005\u0010\u0006R\u0019\u0010\u0008\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\t\u0010\u0006R\u0019\u0010\n\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u000b\u0010\u0006R\u0019\u0010\u000c\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\r\u0010\u0006R\u0019\u0010\u000e\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u000f\u0010\u0006R\u0019\u0010\u0010\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u0011\u0010\u0006R\u0019\u0010\u0012\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u0013\u0010\u0006R\u0019\u0010\u0014\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u0015\u0010\u0006R\u0019\u0010\u0016\u001a\u00020\u0004\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u0017\u0010\u0006\u0082\u0002\u000b\n\u0005\u0008\u00a1\u001e0\u0001\n\u0002\u0008!\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/PColors;",
        "",
        "()V",
        "Accent",
        "Landroidx/compose/ui/graphics/Color;",
        "getAccent-0d7_KjU",
        "()J",
        "J",
        "Bg",
        "getBg-0d7_KjU",
        "Border",
        "getBorder-0d7_KjU",
        "Danger",
        "getDanger-0d7_KjU",
        "Surface",
        "getSurface-0d7_KjU",
        "SurfaceAlt",
        "getSurfaceAlt-0d7_KjU",
        "Text",
        "getText-0d7_KjU",
        "TextDim",
        "getTextDim-0d7_KjU",
        "TextWeak",
        "getTextWeak-0d7_KjU",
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

.field private static final Accent:J

.field private static final Bg:J

.field private static final Border:J

.field private static final Danger:J

.field public static final INSTANCE:Lcom/multitrack/app/player/ui/PColors;

.field private static final Surface:J

.field private static final SurfaceAlt:J

.field private static final Text:J

.field private static final TextDim:J

.field private static final TextWeak:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/player/ui/PColors;

    invoke-direct {v0}, Lcom/multitrack/app/player/ui/PColors;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/ui/PColors;->INSTANCE:Lcom/multitrack/app/player/ui/PColors;

    const-wide v0, 0xff000000L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->Bg:J

    const-wide v0, 0xff0b0b0bL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->Surface:J

    const-wide v0, 0xff141414L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->SurfaceAlt:J

    const-wide v0, 0xff2a2a2aL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->Border:J

    const-wide v0, 0xff00c853L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->Accent:J

    const-wide v0, 0xfff2f2f2L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->Text:J

    const-wide v0, 0xffb3b3b3L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->TextDim:J

    const-wide v0, 0xff7c7c7cL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->TextWeak:J

    const-wide v0, 0xffff5252L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/multitrack/app/player/ui/PColors;->Danger:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAccent-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->Accent:J

    return-wide v0
.end method

.method public final getBg-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->Bg:J

    return-wide v0
.end method

.method public final getBorder-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->Border:J

    return-wide v0
.end method

.method public final getDanger-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->Danger:J

    return-wide v0
.end method

.method public final getSurface-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->Surface:J

    return-wide v0
.end method

.method public final getSurfaceAlt-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->SurfaceAlt:J

    return-wide v0
.end method

.method public final getText-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->Text:J

    return-wide v0
.end method

.method public final getTextDim-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->TextDim:J

    return-wide v0
.end method

.method public final getTextWeak-0d7_KjU()J
    .locals 2

    sget-wide v0, Lcom/multitrack/app/player/ui/PColors;->TextWeak:J

    return-wide v0
.end method
