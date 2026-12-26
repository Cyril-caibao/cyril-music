.class public final enum Lcom/multitrack/app/audio/EqType;
.super Ljava/lang/Enum;
.source "ProQ.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/multitrack/app/audio/EqType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\t\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0017\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007R\u0011\u0010\t\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011j\u0002\u0008\u0012\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/multitrack/app/audio/EqType;",
        "",
        "label",
        "",
        "short",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
        "getLabel",
        "()Ljava/lang/String;",
        "getShort",
        "usesGain",
        "",
        "getUsesGain",
        "()Z",
        "BELL",
        "LOW_SHELF",
        "HIGH_SHELF",
        "HIGH_PASS",
        "LOW_PASS",
        "NOTCH",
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

.field private static final synthetic $VALUES:[Lcom/multitrack/app/audio/EqType;

.field public static final enum BELL:Lcom/multitrack/app/audio/EqType;

.field public static final enum HIGH_PASS:Lcom/multitrack/app/audio/EqType;

.field public static final enum HIGH_SHELF:Lcom/multitrack/app/audio/EqType;

.field public static final enum LOW_PASS:Lcom/multitrack/app/audio/EqType;

.field public static final enum LOW_SHELF:Lcom/multitrack/app/audio/EqType;

.field public static final enum NOTCH:Lcom/multitrack/app/audio/EqType;


# instance fields
.field private final label:Ljava/lang/String;

.field private final short:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/multitrack/app/audio/EqType;
    .locals 6

    sget-object v0, Lcom/multitrack/app/audio/EqType;->BELL:Lcom/multitrack/app/audio/EqType;

    sget-object v1, Lcom/multitrack/app/audio/EqType;->LOW_SHELF:Lcom/multitrack/app/audio/EqType;

    sget-object v2, Lcom/multitrack/app/audio/EqType;->HIGH_SHELF:Lcom/multitrack/app/audio/EqType;

    sget-object v3, Lcom/multitrack/app/audio/EqType;->HIGH_PASS:Lcom/multitrack/app/audio/EqType;

    sget-object v4, Lcom/multitrack/app/audio/EqType;->LOW_PASS:Lcom/multitrack/app/audio/EqType;

    sget-object v5, Lcom/multitrack/app/audio/EqType;->NOTCH:Lcom/multitrack/app/audio/EqType;

    filled-new-array/range {v0 .. v5}, [Lcom/multitrack/app/audio/EqType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 27
    new-instance v0, Lcom/multitrack/app/audio/EqType;

    const/4 v1, 0x0

    const-string v2, "Bell \u5cf0\u503c"

    const-string v3, "BELL"

    invoke-direct {v0, v3, v1, v2, v3}, Lcom/multitrack/app/audio/EqType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/audio/EqType;->BELL:Lcom/multitrack/app/audio/EqType;

    .line 28
    new-instance v0, Lcom/multitrack/app/audio/EqType;

    const-string v1, "Low Shelf \u4f4e\u67b6"

    const-string v2, "LS"

    const-string v3, "LOW_SHELF"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/multitrack/app/audio/EqType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/audio/EqType;->LOW_SHELF:Lcom/multitrack/app/audio/EqType;

    .line 29
    new-instance v0, Lcom/multitrack/app/audio/EqType;

    const-string v1, "High Shelf \u9ad8\u67b6"

    const-string v2, "HS"

    const-string v3, "HIGH_SHELF"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/multitrack/app/audio/EqType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/audio/EqType;->HIGH_SHELF:Lcom/multitrack/app/audio/EqType;

    .line 30
    new-instance v0, Lcom/multitrack/app/audio/EqType;

    const-string v1, "High Pass \u9ad8\u901a"

    const-string v2, "HP"

    const-string v3, "HIGH_PASS"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/multitrack/app/audio/EqType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/audio/EqType;->HIGH_PASS:Lcom/multitrack/app/audio/EqType;

    .line 31
    new-instance v0, Lcom/multitrack/app/audio/EqType;

    const-string v1, "Low Pass \u4f4e\u901a"

    const-string v2, "LP"

    const-string v3, "LOW_PASS"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/multitrack/app/audio/EqType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/audio/EqType;->LOW_PASS:Lcom/multitrack/app/audio/EqType;

    .line 32
    new-instance v0, Lcom/multitrack/app/audio/EqType;

    const-string v1, "Notch \u9677\u6ce2"

    const-string v2, "NT"

    const-string v3, "NOTCH"

    const/4 v4, 0x5

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/multitrack/app/audio/EqType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/multitrack/app/audio/EqType;->NOTCH:Lcom/multitrack/app/audio/EqType;

    invoke-static {}, Lcom/multitrack/app/audio/EqType;->$values()[Lcom/multitrack/app/audio/EqType;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/EqType;->$VALUES:[Lcom/multitrack/app/audio/EqType;

    sget-object v0, Lcom/multitrack/app/audio/EqType;->$VALUES:[Lcom/multitrack/app/audio/EqType;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/EqType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "label"    # Ljava/lang/String;
    .param p4, "short"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/multitrack/app/audio/EqType;->label:Ljava/lang/String;

    iput-object p4, p0, Lcom/multitrack/app/audio/EqType;->short:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/multitrack/app/audio/EqType;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/multitrack/app/audio/EqType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/multitrack/app/audio/EqType;
    .locals 1

    const-class v0, Lcom/multitrack/app/audio/EqType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/multitrack/app/audio/EqType;

    return-object v0
.end method

.method public static values()[Lcom/multitrack/app/audio/EqType;
    .locals 1

    sget-object v0, Lcom/multitrack/app/audio/EqType;->$VALUES:[Lcom/multitrack/app/audio/EqType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/multitrack/app/audio/EqType;

    return-object v0
.end method


# virtual methods
.method public final getLabel()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/multitrack/app/audio/EqType;->label:Ljava/lang/String;

    return-object v0
.end method

.method public final getShort()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/multitrack/app/audio/EqType;->short:Ljava/lang/String;

    return-object v0
.end method

.method public final getUsesGain()Z
    .locals 1

    .line 35
    sget-object v0, Lcom/multitrack/app/audio/EqType;->BELL:Lcom/multitrack/app/audio/EqType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/multitrack/app/audio/EqType;->LOW_SHELF:Lcom/multitrack/app/audio/EqType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/multitrack/app/audio/EqType;->HIGH_SHELF:Lcom/multitrack/app/audio/EqType;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
