.class final Lcom/multitrack/app/player/AppContainer$restoreLastPlayback$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "CyrilApp.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/AppContainer;->restoreLastPlayback-IoAF18A(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.multitrack.app.player.AppContainer"
    f = "CyrilApp.kt"
    i = {
        0x0,
        0x1,
        0x1
    }
    l = {
        0x99,
        0x9a,
        0x9b
    }
    m = "restoreLastPlayback-IoAF18A"
    n = {
        "$this$restoreLastPlayback_IoAF18A_u24lambda_u242",
        "$this$restoreLastPlayback_IoAF18A_u24lambda_u242",
        "active"
    }
    s = {
        "L$0",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/multitrack/app/player/AppContainer;


# direct methods
.method constructor <init>(Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/multitrack/app/player/AppContainer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/multitrack/app/player/AppContainer$restoreLastPlayback$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/AppContainer$restoreLastPlayback$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lcom/multitrack/app/player/AppContainer$restoreLastPlayback$1;->result:Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/player/AppContainer$restoreLastPlayback$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lcom/multitrack/app/player/AppContainer$restoreLastPlayback$1;->label:I

    iget-object v0, p0, Lcom/multitrack/app/player/AppContainer$restoreLastPlayback$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {v0, v1}, Lcom/multitrack/app/player/AppContainer;->access$restoreLastPlayback-IoAF18A(Lcom/multitrack/app/player/AppContainer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    return-object v0
.end method
