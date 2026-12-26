.class public final Lcom/multitrack/app/model/Project$ClipSeg;
.super Ljava/lang/Object;
.source "Project.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/multitrack/app/model/Project;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ClipSeg"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\r\u0008\u0007\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\n\u00a2\u0006\u0002\u0010\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0013R\u0011\u0010\u000b\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0011\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/multitrack/app/model/Project$ClipSeg;",
        "",
        "bufferId",
        "",
        "offset",
        "",
        "length",
        "name",
        "color",
        "gain",
        "",
        "pan",
        "(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;FF)V",
        "getBufferId",
        "()Ljava/lang/String;",
        "getColor",
        "getGain",
        "()F",
        "getLength",
        "()I",
        "getName",
        "getOffset",
        "getPan",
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


# instance fields
.field private final bufferId:Ljava/lang/String;

.field private final color:Ljava/lang/String;

.field private final gain:F

.field private final length:I

.field private final name:Ljava/lang/String;

.field private final offset:I

.field private final pan:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;FF)V
    .locals 1

    const-string v0, "bufferId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "color"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/multitrack/app/model/Project$ClipSeg;->bufferId:Ljava/lang/String;

    iput p2, p0, Lcom/multitrack/app/model/Project$ClipSeg;->offset:I

    iput p3, p0, Lcom/multitrack/app/model/Project$ClipSeg;->length:I

    iput-object p4, p0, Lcom/multitrack/app/model/Project$ClipSeg;->name:Ljava/lang/String;

    iput-object p5, p0, Lcom/multitrack/app/model/Project$ClipSeg;->color:Ljava/lang/String;

    iput p6, p0, Lcom/multitrack/app/model/Project$ClipSeg;->gain:F

    iput p7, p0, Lcom/multitrack/app/model/Project$ClipSeg;->pan:F

    return-void
.end method


# virtual methods
.method public final getBufferId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/model/Project$ClipSeg;->bufferId:Ljava/lang/String;

    return-object v0
.end method

.method public final getColor()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/model/Project$ClipSeg;->color:Ljava/lang/String;

    return-object v0
.end method

.method public final getGain()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/model/Project$ClipSeg;->gain:F

    return v0
.end method

.method public final getLength()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/model/Project$ClipSeg;->length:I

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/multitrack/app/model/Project$ClipSeg;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getOffset()I
    .locals 1

    iget v0, p0, Lcom/multitrack/app/model/Project$ClipSeg;->offset:I

    return v0
.end method

.method public final getPan()F
    .locals 1

    iget v0, p0, Lcom/multitrack/app/model/Project$ClipSeg;->pan:F

    return v0
.end method
