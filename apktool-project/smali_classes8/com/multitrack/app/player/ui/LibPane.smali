.class final enum Lcom/multitrack/app/player/ui/LibPane;
.super Ljava/lang/Enum;
.source "LibraryScreen.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/multitrack/app/player/ui/LibPane;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0007\u0008\u0082\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/multitrack/app/player/ui/LibPane;",
        "",
        "(Ljava/lang/String;I)V",
        "LIST",
        "ARTISTS",
        "ALBUMS",
        "PLAYLISTS",
        "SETTINGS",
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

.field private static final synthetic $VALUES:[Lcom/multitrack/app/player/ui/LibPane;

.field public static final enum ALBUMS:Lcom/multitrack/app/player/ui/LibPane;

.field public static final enum ARTISTS:Lcom/multitrack/app/player/ui/LibPane;

.field public static final enum LIST:Lcom/multitrack/app/player/ui/LibPane;

.field public static final enum PLAYLISTS:Lcom/multitrack/app/player/ui/LibPane;

.field public static final enum SETTINGS:Lcom/multitrack/app/player/ui/LibPane;


# direct methods
.method private static final synthetic $values()[Lcom/multitrack/app/player/ui/LibPane;
    .locals 5

    sget-object v0, Lcom/multitrack/app/player/ui/LibPane;->LIST:Lcom/multitrack/app/player/ui/LibPane;

    sget-object v1, Lcom/multitrack/app/player/ui/LibPane;->ARTISTS:Lcom/multitrack/app/player/ui/LibPane;

    sget-object v2, Lcom/multitrack/app/player/ui/LibPane;->ALBUMS:Lcom/multitrack/app/player/ui/LibPane;

    sget-object v3, Lcom/multitrack/app/player/ui/LibPane;->PLAYLISTS:Lcom/multitrack/app/player/ui/LibPane;

    sget-object v4, Lcom/multitrack/app/player/ui/LibPane;->SETTINGS:Lcom/multitrack/app/player/ui/LibPane;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/multitrack/app/player/ui/LibPane;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/multitrack/app/player/ui/LibPane;

    const-string v1, "LIST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/multitrack/app/player/ui/LibPane;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/multitrack/app/player/ui/LibPane;->LIST:Lcom/multitrack/app/player/ui/LibPane;

    new-instance v0, Lcom/multitrack/app/player/ui/LibPane;

    const-string v1, "ARTISTS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/multitrack/app/player/ui/LibPane;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/multitrack/app/player/ui/LibPane;->ARTISTS:Lcom/multitrack/app/player/ui/LibPane;

    new-instance v0, Lcom/multitrack/app/player/ui/LibPane;

    const-string v1, "ALBUMS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/multitrack/app/player/ui/LibPane;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/multitrack/app/player/ui/LibPane;->ALBUMS:Lcom/multitrack/app/player/ui/LibPane;

    new-instance v0, Lcom/multitrack/app/player/ui/LibPane;

    const-string v1, "PLAYLISTS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/multitrack/app/player/ui/LibPane;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/multitrack/app/player/ui/LibPane;->PLAYLISTS:Lcom/multitrack/app/player/ui/LibPane;

    new-instance v0, Lcom/multitrack/app/player/ui/LibPane;

    const-string v1, "SETTINGS"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/multitrack/app/player/ui/LibPane;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/multitrack/app/player/ui/LibPane;->SETTINGS:Lcom/multitrack/app/player/ui/LibPane;

    invoke-static {}, Lcom/multitrack/app/player/ui/LibPane;->$values()[Lcom/multitrack/app/player/ui/LibPane;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/ui/LibPane;->$VALUES:[Lcom/multitrack/app/player/ui/LibPane;

    sget-object v0, Lcom/multitrack/app/player/ui/LibPane;->$VALUES:[Lcom/multitrack/app/player/ui/LibPane;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/player/ui/LibPane;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/multitrack/app/player/ui/LibPane;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/multitrack/app/player/ui/LibPane;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/multitrack/app/player/ui/LibPane;
    .locals 1

    const-class v0, Lcom/multitrack/app/player/ui/LibPane;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/player/ui/LibPane;

    return-object v0
.end method

.method public static values()[Lcom/multitrack/app/player/ui/LibPane;
    .locals 1

    sget-object v0, Lcom/multitrack/app/player/ui/LibPane;->$VALUES:[Lcom/multitrack/app/player/ui/LibPane;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/multitrack/app/player/ui/LibPane;

    return-object v0
.end method
