.class final Lcom/multitrack/app/audio/Biquad;
.super Ljava/lang/Object;
.source "Dsp.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/multitrack/app/audio/Biquad$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\t\n\u0002\u0010\u0014\n\u0002\u0008\u0003\u0008\u0002\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/multitrack/app/audio/Biquad;",
        "",
        "()V",
        "a1",
        "",
        "a2",
        "b0",
        "b1",
        "b2",
        "x1",
        "x2",
        "y1",
        "y2",
        "process",
        "",
        "x",
        "Companion",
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
.field public static final Companion:Lcom/multitrack/app/audio/Biquad$Companion;


# instance fields
.field private a1:D

.field private a2:D

.field private b0:D

.field private b1:D

.field private b2:D

.field private x1:D

.field private x2:D

.field private y1:D

.field private y2:D


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/multitrack/app/audio/Biquad$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/multitrack/app/audio/Biquad$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/multitrack/app/audio/Biquad;->Companion:Lcom/multitrack/app/audio/Biquad$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/multitrack/app/audio/Biquad;->b0:D

    .line 180
    return-void
.end method

.method public static final synthetic access$setA1$p(Lcom/multitrack/app/audio/Biquad;D)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/audio/Biquad;
    .param p1, "<set-?>"    # D

    .line 180
    iput-wide p1, p0, Lcom/multitrack/app/audio/Biquad;->a1:D

    return-void
.end method

.method public static final synthetic access$setA2$p(Lcom/multitrack/app/audio/Biquad;D)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/audio/Biquad;
    .param p1, "<set-?>"    # D

    .line 180
    iput-wide p1, p0, Lcom/multitrack/app/audio/Biquad;->a2:D

    return-void
.end method

.method public static final synthetic access$setB0$p(Lcom/multitrack/app/audio/Biquad;D)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/audio/Biquad;
    .param p1, "<set-?>"    # D

    .line 180
    iput-wide p1, p0, Lcom/multitrack/app/audio/Biquad;->b0:D

    return-void
.end method

.method public static final synthetic access$setB1$p(Lcom/multitrack/app/audio/Biquad;D)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/audio/Biquad;
    .param p1, "<set-?>"    # D

    .line 180
    iput-wide p1, p0, Lcom/multitrack/app/audio/Biquad;->b1:D

    return-void
.end method

.method public static final synthetic access$setB2$p(Lcom/multitrack/app/audio/Biquad;D)V
    .locals 0
    .param p0, "$this"    # Lcom/multitrack/app/audio/Biquad;
    .param p1, "<set-?>"    # D

    .line 180
    iput-wide p1, p0, Lcom/multitrack/app/audio/Biquad;->b2:D

    return-void
.end method


# virtual methods
.method public final process([F)[F
    .locals 11
    .param p1, "x"    # [F

    const-string v0, "x"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    array-length v0, p1

    new-array v0, v0, [F

    .line 234
    .local v0, "y":[F
    const/4 v1, 0x0

    .local v1, "i":I
    array-length v2, p1

    :goto_0
    if-ge v1, v2, :cond_0

    .line 235
    aget v3, p1, v1

    float-to-double v3, v3

    .line 236
    .local v3, "v":D
    iget-wide v5, p0, Lcom/multitrack/app/audio/Biquad;->b0:D

    mul-double/2addr v5, v3

    iget-wide v7, p0, Lcom/multitrack/app/audio/Biquad;->b1:D

    iget-wide v9, p0, Lcom/multitrack/app/audio/Biquad;->x1:D

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    iget-wide v7, p0, Lcom/multitrack/app/audio/Biquad;->b2:D

    iget-wide v9, p0, Lcom/multitrack/app/audio/Biquad;->x2:D

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    iget-wide v7, p0, Lcom/multitrack/app/audio/Biquad;->a1:D

    iget-wide v9, p0, Lcom/multitrack/app/audio/Biquad;->y1:D

    mul-double/2addr v7, v9

    sub-double/2addr v5, v7

    iget-wide v7, p0, Lcom/multitrack/app/audio/Biquad;->a2:D

    iget-wide v9, p0, Lcom/multitrack/app/audio/Biquad;->y2:D

    mul-double/2addr v7, v9

    sub-double/2addr v5, v7

    .line 237
    .local v5, "out":D
    iget-wide v7, p0, Lcom/multitrack/app/audio/Biquad;->x1:D

    iput-wide v7, p0, Lcom/multitrack/app/audio/Biquad;->x2:D

    iput-wide v3, p0, Lcom/multitrack/app/audio/Biquad;->x1:D

    .line 238
    iget-wide v7, p0, Lcom/multitrack/app/audio/Biquad;->y1:D

    iput-wide v7, p0, Lcom/multitrack/app/audio/Biquad;->y2:D

    iput-wide v5, p0, Lcom/multitrack/app/audio/Biquad;->y1:D

    .line 239
    double-to-float v7, v5

    aput v7, v0, v1

    .line 234
    .end local v3    # "v":D
    .end local v5    # "out":D
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 241
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method
