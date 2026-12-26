.class public final Lcom/multitrack/app/audio/dfn3/Dfn3Assets;
.super Ljava/lang/Object;
.source "Dfn3Assets.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0004J\u0006\u0010\u0010\u001a\u00020\nR\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\t\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/multitrack/app/audio/dfn3/Dfn3Assets;",
        "",
        "()V",
        "appContext",
        "Landroid/content/Context;",
        "lastError",
        "",
        "getLastError",
        "()Ljava/lang/String;",
        "ready",
        "",
        "getReady",
        "()Z",
        "install",
        "",
        "context",
        "prepare",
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

.field public static final INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3Assets;

.field private static volatile appContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;

    invoke-direct {v0}, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;-><init>()V

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;->INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3Assets;

    const/16 v0, 0x8

    sput v0, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLastError()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3;

    invoke-virtual {v0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getLastError()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getReady()Z
    .locals 1

    .line 26
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3;

    invoke-virtual {v0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getReady()Z

    move-result v0

    return v0
.end method

.method public final install(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;->appContext:Landroid/content/Context;

    .line 23
    return-void
.end method

.method public final prepare()Z
    .locals 3

    .line 38
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3;->INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3;

    invoke-virtual {v0}, Lcom/multitrack/app/audio/dfn3/Dfn3;->getReady()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 39
    :cond_0
    sget-object v0, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;->appContext:Landroid/content/Context;

    if-nez v0, :cond_1

    move-object v0, p0

    check-cast v0, Lcom/multitrack/app/audio/dfn3/Dfn3Assets;

    .local v0, "$this$prepare_u24lambda_u240":Lcom/multitrack/app/audio/dfn3/Dfn3Assets;
    const/4 v1, 0x0

    .line 40
    .local v1, "$i$a$-run-Dfn3Assets$prepare$ctx$1":I
    const/4 v2, 0x0

    return v2

    .end local v0    # "$this$prepare_u24lambda_u240":Lcom/multitrack/app/audio/dfn3/Dfn3Assets;
    .end local v1    # "$i$a$-run-Dfn3Assets$prepare$ctx$1":I
    :cond_1
    nop

    .line 42
    .local v0, "ctx":Landroid/content/Context;
    sget-object v1, Lcom/multitrack/app/audio/dfn3/Dfn3;->INSTANCE:Lcom/multitrack/app/audio/dfn3/Dfn3;

    new-instance v2, Lcom/multitrack/app/audio/dfn3/Dfn3Assets$prepare$1;

    invoke-direct {v2, v0}, Lcom/multitrack/app/audio/dfn3/Dfn3Assets$prepare$1;-><init>(Landroid/content/Context;)V

    check-cast v2, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v1, v2}, Lcom/multitrack/app/audio/dfn3/Dfn3;->prepare(Lkotlin/jvm/functions/Function1;)Z

    move-result v1

    return v1
.end method
