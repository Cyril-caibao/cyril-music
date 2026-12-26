.class final Lcom/multitrack/app/player/AppContainer$playExternal$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "CyrilApp.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/multitrack/app/player/AppContainer;->playExternal(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        0x1
    }
    l = {
        0x91,
        0x92,
        0x93
    }
    m = "playExternal"
    n = {
        "$this$playExternal_u24lambda_u241",
        "$this$playExternal_u24lambda_u241"
    }
    s = {
        "L$0",
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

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
            "Lcom/multitrack/app/player/AppContainer$playExternal$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/multitrack/app/player/AppContainer$playExternal$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iput-object p1, p0, Lcom/multitrack/app/player/AppContainer$playExternal$1;->result:Ljava/lang/Object;

    iget v0, p0, Lcom/multitrack/app/player/AppContainer$playExternal$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lcom/multitrack/app/player/AppContainer$playExternal$1;->label:I

    iget-object v0, p0, Lcom/multitrack/app/player/AppContainer$playExternal$1;->this$0:Lcom/multitrack/app/player/AppContainer;

    const/4 v1, 0x0

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    invoke-virtual {v0, v1, v2}, Lcom/multitrack/app/player/AppContainer;->playExternal(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
