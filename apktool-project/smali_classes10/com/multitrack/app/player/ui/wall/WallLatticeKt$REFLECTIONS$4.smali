.class final Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;
.super Lkotlin/jvm/internal/Lambda;
.source "WallLattice.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/player/ui/wall/WallLatticeKt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
        "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "Lcom/multitrack/app/player/ui/wall/BlockSlot;",
        "it",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;

    invoke-direct {v0}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;-><init>()V

    sput-object v0, Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;->INSTANCE:Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/multitrack/app/player/ui/wall/BlockSlot;)Lcom/multitrack/app/player/ui/wall/BlockSlot;
    .locals 9
    .param p1, "it"    # Lcom/multitrack/app/player/ui/wall/BlockSlot;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getX()I

    move-result v0

    rsub-int/lit8 v0, v0, 0xc

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getCols()I

    move-result v1

    sub-int v3, v0, v1

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getY()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x8

    invoke-virtual {p1}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->getRows()I

    move-result v1

    sub-int v4, v0, v1

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v8}, Lcom/multitrack/app/player/ui/wall/BlockSlot;->copy$default(Lcom/multitrack/app/player/ui/wall/BlockSlot;IIIIILjava/lang/Object;)Lcom/multitrack/app/player/ui/wall/BlockSlot;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 101
    move-object v0, p1

    check-cast v0, Lcom/multitrack/app/player/ui/wall/BlockSlot;

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/wall/WallLatticeKt$REFLECTIONS$4;->invoke(Lcom/multitrack/app/player/ui/wall/BlockSlot;)Lcom/multitrack/app/player/ui/wall/BlockSlot;

    move-result-object v0

    return-object v0
.end method
