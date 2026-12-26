.class final Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;
.super Ljava/lang/Object;
.source "Dfn3.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/audio/dfn3/Dfn3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Spectrum"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\n\u0008\u0002\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;",
        "",
        "re",
        "",
        "im",
        "erb",
        "cplx",
        "([F[F[F[F)V",
        "getCplx",
        "()[F",
        "getErb",
        "getIm",
        "getRe",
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


# instance fields
.field private final cplx:[F

.field private final erb:[F

.field private final im:[F

.field private final re:[F


# direct methods
.method public constructor <init>([F[F[F[F)V
    .locals 1
    .param p1, "re"    # [F
    .param p2, "im"    # [F
    .param p3, "erb"    # [F
    .param p4, "cplx"    # [F

    const-string v0, "re"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "im"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "erb"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cplx"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 353
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 354
    iput-object p1, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->re:[F

    .line 355
    iput-object p2, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->im:[F

    .line 356
    iput-object p3, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->erb:[F

    .line 357
    iput-object p4, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->cplx:[F

    .line 353
    return-void
.end method


# virtual methods
.method public final getCplx()[F
    .locals 1

    .line 357
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->cplx:[F

    return-object v0
.end method

.method public final getErb()[F
    .locals 1

    .line 356
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->erb:[F

    return-object v0
.end method

.method public final getIm()[F
    .locals 1

    .line 355
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->im:[F

    return-object v0
.end method

.method public final getRe()[F
    .locals 1

    .line 354
    iget-object v0, p0, Lcom/multitrack/app/audio/dfn3/Dfn3$Spectrum;->re:[F

    return-object v0
.end method
