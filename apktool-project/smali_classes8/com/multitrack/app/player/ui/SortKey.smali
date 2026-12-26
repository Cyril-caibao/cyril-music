.class final enum Lcom/multitrack/app/player/ui/SortKey;
.super Ljava/lang/Enum;
.source "LibraryScreen.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/multitrack/app/player/ui/SortKey;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\u0008\u0082\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u000f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/SortKey;",
        "",
        "label",
        "",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getLabel",
        "()Ljava/lang/String;",
        "TITLE",
        "ARTIST",
        "ALBUM",
        "ADDED",
        "DURATION",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/multitrack/app/player/ui/SortKey;

.field public static final enum ADDED:Lcom/multitrack/app/player/ui/SortKey;

.field public static final enum ALBUM:Lcom/multitrack/app/player/ui/SortKey;

.field public static final enum ARTIST:Lcom/multitrack/app/player/ui/SortKey;

.field public static final enum DURATION:Lcom/multitrack/app/player/ui/SortKey;

.field public static final enum TITLE:Lcom/multitrack/app/player/ui/SortKey;


# instance fields
.field private final label:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/multitrack/app/player/ui/SortKey;
    .locals 5

    sget-object v0, Lcom/multitrack/app/player/ui/SortKey;->TITLE:Lcom/multitrack/app/player/ui/SortKey;

    sget-object v1, Lcom/multitrack/app/player/ui/SortKey;->ARTIST:Lcom/multitrack/app/player/ui/SortKey;

    sget-object v2, Lcom/multitrack/app/player/ui/SortKey;->ALBUM:Lcom/multitrack/app/player/ui/SortKey;

    sget-object v3, Lcom/multitrack/app/player/ui/SortKey;->ADDED:Lcom/multitrack/app/player/ui/SortKey;

    sget-object v4, Lcom/multitrack/app/player/ui/SortKey;->DURATION:Lcom/multitrack/app/player/ui/SortKey;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/multitrack/app/player/ui/SortKey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/multitrack/app/player/ui/SortKey;

    const/4 v1, 0x0

    const-string v2, "\u6807\u9898"

    const-string v3, "TITLE"

    invoke-direct {v0, v3, v1, v2}, Lcom/multitrack/app/player/ui/SortKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/player/ui/SortKey;->TITLE:Lcom/multitrack/app/player/ui/SortKey;

    new-instance v0, Lcom/multitrack/app/player/ui/SortKey;

    const/4 v1, 0x1

    const-string v2, "\u827a\u672f\u5bb6"

    const-string v3, "ARTIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/multitrack/app/player/ui/SortKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/player/ui/SortKey;->ARTIST:Lcom/multitrack/app/player/ui/SortKey;

    new-instance v0, Lcom/multitrack/app/player/ui/SortKey;

    const/4 v1, 0x2

    const-string v2, "\u4e13\u8f91"

    const-string v3, "ALBUM"

    invoke-direct {v0, v3, v1, v2}, Lcom/multitrack/app/player/ui/SortKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/player/ui/SortKey;->ALBUM:Lcom/multitrack/app/player/ui/SortKey;

    new-instance v0, Lcom/multitrack/app/player/ui/SortKey;

    const/4 v1, 0x3

    const-string v2, "\u6700\u8fd1\u6dfb\u52a0"

    const-string v3, "ADDED"

    invoke-direct {v0, v3, v1, v2}, Lcom/multitrack/app/player/ui/SortKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/player/ui/SortKey;->ADDED:Lcom/multitrack/app/player/ui/SortKey;

    new-instance v0, Lcom/multitrack/app/player/ui/SortKey;

    const/4 v1, 0x4

    const-string v2, "\u65f6\u957f"

    const-string v3, "DURATION"

    invoke-direct {v0, v3, v1, v2}, Lcom/multitrack/app/player/ui/SortKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/player/ui/SortKey;->DURATION:Lcom/multitrack/app/player/ui/SortKey;

    invoke-static {}, Lcom/multitrack/app/player/ui/SortKey;->$values()[Lcom/multitrack/app/player/ui/SortKey;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/ui/SortKey;->$VALUES:[Lcom/multitrack/app/player/ui/SortKey;

    sget-object v0, Lcom/multitrack/app/player/ui/SortKey;->$VALUES:[Lcom/multitrack/app/player/ui/SortKey;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/ui/SortKey;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/multitrack/app/player/ui/SortKey;->label:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/multitrack/app/player/ui/SortKey;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/multitrack/app/player/ui/SortKey;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/multitrack/app/player/ui/SortKey;
    .locals 1

    const-class v0, Lcom/multitrack/app/player/ui/SortKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/SortKey;

    return-object v0
.end method

.method public static values()[Lcom/multitrack/app/player/ui/SortKey;
    .locals 1

    sget-object v0, Lcom/multitrack/app/player/ui/SortKey;->$VALUES:[Lcom/multitrack/app/player/ui/SortKey;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/multitrack/app/player/ui/SortKey;

    return-object v0
.end method


# virtual methods
.method public final getLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/player/ui/SortKey;->label:Ljava/lang/String;

    return-object v0
.end method
