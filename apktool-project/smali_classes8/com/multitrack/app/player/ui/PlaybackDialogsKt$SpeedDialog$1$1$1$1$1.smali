.class final Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SpeedDialog$1$1$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "PlaybackDialogs.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SpeedDialog$1$1;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Float;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "nv",
        "",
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


# instance fields
.field final synthetic $onSet:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $v$delegate:Landroidx/compose/runtime/MutableFloatState;


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableFloatState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SpeedDialog$1$1$1$1$1;->$onSet:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SpeedDialog$1$1$1$1$1;->$v$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SpeedDialog$1$1$1$1$1;->invoke(F)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(F)V
    .locals 3

    iget-object v0, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SpeedDialog$1$1$1$1$1;->$v$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v2, p1, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-static {v0, v2}, Lcom/multitrack/app/player/ui/PlaybackDialogsKt;->access$SpeedDialog$lambda$2(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v0, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SpeedDialog$1$1$1$1$1;->$onSet:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/multitrack/app/player/ui/PlaybackDialogsKt$SpeedDialog$1$1$1$1$1;->$v$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1}, Lcom/multitrack/app/player/ui/PlaybackDialogsKt;->access$SpeedDialog$lambda$1(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
