.class public final Lcom/multitrack/app/model/TypesKt;
.super Ljava/lang/Object;
.source "Types.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\"\u0014\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0003"
    }
    d2 = {
        "PALETTE",
        "",
        "",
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
.field private static final PALETTE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    nop

    const/16 v0, 0x14

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "#3d7bff"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "#ff6b6b"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "#21c08b"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "#ffb020"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "#a06bff"

    aput-object v2, v0, v1

    const-string v1, "#ff7ac0"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    nop

    const-string v1, "#36c5f0"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    nop

    const-string v1, "#9ccc65"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    nop

    const-string v1, "#ff8a65"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    nop

    const-string v1, "#7986cb"

    const/16 v2, 0x9

    aput-object v1, v0, v2

    nop

    const-string v1, "#4db6ac"

    const/16 v2, 0xa

    aput-object v1, v0, v2

    nop

    const-string v1, "#fff176"

    const/16 v2, 0xb

    aput-object v1, v0, v2

    nop

    const-string v1, "#ba68c8"

    const/16 v2, 0xc

    aput-object v1, v0, v2

    nop

    const-string v1, "#4fc3f7"

    const/16 v2, 0xd

    aput-object v1, v0, v2

    nop

    const-string v1, "#aed581"

    const/16 v2, 0xe

    aput-object v1, v0, v2

    nop

    const-string v1, "#ffb74d"

    const/16 v2, 0xf

    aput-object v1, v0, v2

    nop

    const-string v1, "#f06292"

    const/16 v2, 0x10

    aput-object v1, v0, v2

    nop

    const-string v1, "#9575cd"

    const/16 v2, 0x11

    aput-object v1, v0, v2

    nop

    const-string v1, "#4dd0e1"

    const/16 v2, 0x12

    aput-object v1, v0, v2

    nop

    const-string v1, "#81c784"

    const/16 v2, 0x13

    aput-object v1, v0, v2

    nop

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/model/TypesKt;->PALETTE:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getPALETTE$p()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/multitrack/app/model/TypesKt;->PALETTE:Ljava/util/List;

    return-object v0
.end method
