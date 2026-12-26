.class final Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$4$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TimelineViews.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/ui/TimelineViewsKt;->TrackHeaderView(Lcom/multitrack/app/model/Track;Lcom/multitrack/app/ui/EditorState;Lcom/multitrack/app/ui/Geom;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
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
.field final synthetic $track:Lcom/multitrack/app/model/Track;


# direct methods
.method constructor <init>(Lcom/multitrack/app/model/Track;)V
    .locals 1

    iput-object p1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$4$2$1$1;->$track:Lcom/multitrack/app/model/Track;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$4$2$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    iget-object v0, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$4$2$1$1;->$track:Lcom/multitrack/app/model/Track;

    iget-object v1, p0, Lcom/multitrack/app/ui/TimelineViewsKt$TrackHeaderView$4$2$1$1;->$track:Lcom/multitrack/app/model/Track;

    invoke-virtual {v1}, Lcom/multitrack/app/model/Track;->getMute()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/multitrack/app/model/Track;->setMute(Z)V

    sget-object v0, Lcom/multitrack/app/model/Project;->INSTANCE:Lcom/multitrack/app/model/Project;

    invoke-virtual {v0}, Lcom/multitrack/app/model/Project;->notifyChanged()V

    return-void
.end method
